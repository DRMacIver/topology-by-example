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
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IntegerBroom
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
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
private noncomputable abbrev sp4 := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev sp5 := unitInterval ⊕ unitInterval
private noncomputable abbrev sp6 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp7 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp8 := (ℕ → ℝ) ⊕ (unitInterval)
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
private theorem fact2 : ¬(PreconnectedSpace (sp8)) :=
  have _h3 : Nonempty (ℕ → ℝ) := condition0
  have _h5 : Nonempty unitInterval := condition1
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h8 : Nonempty (ℕ → ℝ) := condition0
  have _h9 : Nonempty unitInterval := condition1
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : LocallyConnectedSpace (sp8) :=
  propLogic56 _ _ _ Shared02.fact264 Shared03.fact426 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic32 _ _ _ Shared02.fact259 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact265 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact271 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact272 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact273 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact268 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(DiscreteTopology (sp8)) :=
  propLogic32 _ _ _ Shared02.fact257 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact266 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact15 : ¬(ContractibleSpace (sp8)) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact17 : ¬(CompactSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact244 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact263 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(SigmaCompactSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact270 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact533 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic35 _ _ _ Shared02.fact261 Shared03.fact419 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h48 : Nonempty (ℕ → ℝ) := condition0
  have _h49 : Nonempty unitInterval := condition1
  propLogic254 _ _ _ _ _ Shared02.fact263 Shared03.fact424 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ _ Shared02.fact269 Shared03.fact434 Shared02.fact260 Shared03.fact424 Shared03.fact433 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic37 _ _ _ Shared02.fact267 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact27 : SecondCountableTopology (sp8) :=
  propLogic56 _ _ _ Shared02.fact251 Shared03.fact448 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic32 _ _ _ Shared02.fact258 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h64 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h59 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact27 fact28 h64
  exact h59
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact256 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact255 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic56 _ _ _ Shared02.fact246 Shared03.fact401 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic56 _ _ _ Shared02.fact269 Shared03.fact434 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact36 : PreconnectedSpace (Circle × Circle) :=
  propLogic88 _ _ Shared01.fact139 Shared01.fact139 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact37 : PreconnectedSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact179 fact36 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact38 : PreconnectedSpace (sp0) :=
  propLogic17 _ _ _ fact37 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic88 _ _ Shared01.fact138 Shared01.fact138 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact225 fact39 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ _ _ fact40 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty (ℕ → unitInterval) := by
  have h92 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h94 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h93 : Nonempty (ℕ → unitInterval) := condition42
  let : Nonempty (ℕ → unitInterval) := h93
  have h95 : Nonempty TopologyByExample.RationalTangentDisc := condition43
  let : Nonempty TopologyByExample.RationalTangentDisc := h95
  have h91 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty Circle := by
  have h98 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty (Circle × Circle) := by
  have h99 : Nonempty Circle := condition45
  let : Nonempty Circle := h99
  have h100 : Nonempty Circle := condition45
  let : Nonempty Circle := h100
  have h97 : Nonempty (Circle × Circle) := inferInstance
  exact h97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty (sp1) := by
  have h96 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h96
  have h101 : Nonempty (Circle × Circle) := condition46
  let : Nonempty (Circle × Circle) := h101
  have h90 : Nonempty (sp1) := inferInstance
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty TopologyByExample.CombSpace := by
  have h103 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h103
private theorem fact49 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h102 : Nonempty (sp1) := condition47
  have _h104 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared03.fact228 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(DiscreteTopology (sp1)) :=
  have _h109 : Nonempty (Circle × Circle) := condition46
  propLogic30 _ _ Shared00.fact197 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact51 : ¬(Subsingleton (sp1)) :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic115 _ _ _ fact51 Shared03.fact254 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact53 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact54 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h116 : Nonempty (sp1) := condition47
  have _h117 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared03.fact255 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h120 : Nonempty (sp1) := condition47
  have _h121 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared03.fact230 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h124 : Nonempty (sp1) := condition47
  have _h125 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared03.fact257 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h128 : Nonempty (sp1) := condition47
  have _h129 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared03.fact262 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h132 : Nonempty (sp1) := condition47
  have _h133 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic60 _ _ _ Shared02.fact39 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(DiscreteTopology (sp0)) :=
  have _h136 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic30 _ _ fact50 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h139 : Nonempty (sp1) := condition47
  have _h140 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic118 _ _ _ Shared03.fact242 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : LocallyCompactSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact390 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.SoberSpace Circle :=
  propLogic0 _ _ Shared02.fact401 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
private theorem fact63 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic88 _ _ fact62 fact62 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
private theorem fact65 : BaireSpace (sp1) :=
  have _h152 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h153 : Nonempty (Circle × Circle) := condition46
  propLogic255 _ _ _ _ _ _ _ Shared00.fact168 fact61 fact64 («conditional_rule.product-baire-transfers» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact66 : T1Space (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact402 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact67 : T1Space (sp1) :=
  propLogic17 _ _ _ Shared00.fact253 fact66 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact68 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic69 _ _ _ Shared00.fact204 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h161 : Nonempty (sp1) := condition47
  have _h162 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ fact65 fact67 fact68 Shared03.fact230 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact71 : ¬(ContractibleSpace (sp1)) :=
  propLogic60 _ _ _ fact70 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact72 : ¬(ContractibleSpace (sp0)) :=
  propLogic69 _ _ _ fact71 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic116 _ _ _ Shared00.fact200 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact74 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic116 _ _ _ fact73 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : ¬(CompactSpace (sp1)) :=
  have _h174 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h175 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact173 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact76 : ¬(CompactSpace (sp0)) :=
  have _h177 : Nonempty (sp1) := condition47
  have _h178 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic69 _ _ _ fact75 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(LocallyCompactSpace (sp1)) :=
  have _h182 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h183 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact206 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact78 : ¬(LocallyCompactSpace (sp0)) :=
  have _h185 : Nonempty (sp1) := condition47
  have _h186 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic116 _ _ _ fact77 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : SigmaCompactSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact399 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact80 : SigmaCompactSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact247 fact79 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact81 : SigmaCompactSpace (sp0) :=
  propLogic17 _ _ _ fact80 Shared03.fact209 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic51 _ _ Shared01.fact163 Shared01.fact163 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact83 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared00.fact221 fact82 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact84 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic97 _ _ _ fact83 Shared02.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic60 _ _ _ Shared02.fact29 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have _h205 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h206 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact264 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact87 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h208 : Nonempty (sp1) := condition47
  have _h209 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic69 _ _ _ fact86 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ fact87 fact84 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact90 : SecondCountableTopology (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact366 Shared02.fact366 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact91 : SecondCountableTopology (sp1) :=
  propLogic17 _ _ _ Shared00.fact242 fact90 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact92 : SecondCountableTopology (sp0) :=
  propLogic17 _ _ _ fact91 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : T2Space (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact401 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact94 : T2Space (sp1) :=
  propLogic17 _ _ _ Shared00.fact254 fact93 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact95 : T2Space (sp0) :=
  propLogic17 _ _ _ fact94 Shared03.fact191 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic26 _ _ _ _ _ fact81 fact92 fact95 fact78 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact98 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h231 : Nonempty (sp1) := condition47
  have _h232 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic118 _ _ _ Shared02.fact38 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact99 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h235 : Nonempty (sp1) := condition47
  have _h236 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic226 _ _ _ _ _ Shared03.fact181 Shared03.fact233 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have _h240 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h241 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact259 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact101 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h243 : Nonempty (sp1) := condition47
  have _h244 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic115 _ _ _ fact100 Shared03.fact255 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h248 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h249 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact193 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact103 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h251 : Nonempty (sp1) := condition47
  have _h252 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic116 _ _ _ fact102 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have _h256 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h257 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact198 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact105 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h259 : Nonempty (sp1) := condition47
  have _h260 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic116 _ _ _ fact104 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have _h264 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h265 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact188 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact107 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h267 : Nonempty (sp1) := condition47
  have _h268 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic116 _ _ _ fact106 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have _h272 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h273 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact263 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact109 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h275 : Nonempty (sp1) := condition47
  have _h276 : Nonempty TopologyByExample.CombSpace := condition48
  propLogic116 _ _ _ fact108 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact358 Shared02.fact358 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact167 fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic17 _ _ _ fact111 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact365 Shared02.fact365 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact245 fact113 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic17 _ _ _ fact114 Shared03.fact247 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic88 _ _ Shared01.fact161 Shared01.fact161 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact117 : LocallyConnectedSpace (sp1) :=
  propLogic17 _ _ _ Shared00.fact213 fact116 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact118 : ¬(Subsingleton (Circle × Circle)) :=
  have _h296 : Nonempty (Circle × Circle) := condition46
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact119 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic115 _ _ _ Shared00.fact248 fact118 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact120 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact121 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have _h302 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h303 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact258 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact122 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h306 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h307 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact262 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h310 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h311 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact268 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact124 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h314 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h315 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared00.fact237 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact125 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have _h318 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h319 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact233 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact126 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h323 : Nonempty Circle := condition45
  have _h324 : Nonempty Circle := condition45
  propLogic52 _ _ Shared02.fact404 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact127 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have _h326 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h327 : Nonempty (Circle × Circle) := condition46
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact168 Shared00.fact253 Shared00.fact204 fact126 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact128 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic119 _ _ _ fact86 fact83 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact130 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic26 _ _ _ _ _ fact80 fact91 fact94 fact77 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact132 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h338 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h339 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared00.fact235 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact133 : CompactSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact354 Shared02.fact354 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact134 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h345 : Nonempty Circle := condition45
  have _h346 : Nonempty Circle := condition45
  propLogic256 _ _ _ Shared02.fact354 Shared02.fact385 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact135 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h348 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h349 : Nonempty (Circle × Circle) := condition46
  propLogic226 _ _ _ _ _ fact133 fact134 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact136 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h353 : Nonempty Circle := condition45
  have _h354 : Nonempty Circle := condition45
  propLogic52 _ _ Shared02.fact408 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have _h356 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := condition44
  have _h357 : Nonempty (Circle × Circle) := condition46
  propLogic115 _ _ _ Shared00.fact259 fact136 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty (ℕ → Bool) := by
  have h361 : Nonempty (ℕ → Bool) := inferInstance
  exact h361
private theorem fact139 : ¬(PreconnectedSpace (sp4)) :=
  have _h360 : Nonempty (Circle × Circle) := condition46
  have _h362 : Nonempty (ℕ → Bool) := condition138
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h365 : Nonempty (Circle × Circle) := condition46
  have _h366 : Nonempty (ℕ → Bool) := condition138
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic60 _ _ _ Shared03.fact240 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact143 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact144 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ fact143 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact136 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact147 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ fact126 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h382 : Nonempty Circle := condition45
  have _h383 : Nonempty Circle := condition45
  propLogic52 _ _ Shared02.fact410 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ fact148 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact150 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h388 : Nonempty Circle := condition45
  have _h389 : Nonempty Circle := condition45
  propLogic52 _ _ Shared02.fact419 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ fact150 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic60 _ _ _ Shared03.fact244 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : ¬(DiscreteTopology (sp4)) :=
  propLogic60 _ _ _ Shared03.fact219 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact154 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h398 : Nonempty Circle := condition45
  have _h399 : Nonempty Circle := condition45
  propLogic89 _ _ Shared02.fact393 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : ¬(ContractibleSpace (sp4)) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact158 : CompactSpace (sp4) :=
  propLogic65 _ _ _ fact133 Shared03.fact180 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : LocallyCompactSpace (sp4) :=
  propLogic65 _ _ _ fact61 Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact160 : SigmaCompactSpace (sp4) :=
  propLogic65 _ _ _ fact79 Shared03.fact249 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared03.fact282 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic52 _ _ Shared02.fact387 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact163 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic97 _ _ _ fact162 Shared03.fact227 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h419 : Nonempty (Circle × Circle) := condition46
  have _h420 : Nonempty (ℕ → Bool) := condition138
  propLogic257 _ _ _ fact116 Shared03.fact240 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact165 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact166 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact167 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic17 _ _ _ fact166 Shared03.fact270 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic118 _ _ _ Shared03.fact284 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ fact133 Shared03.fact180 fact134 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact171 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact172 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ fact171 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact174 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ fact173 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact175 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact176 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact175 Shared02.fact377 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact368 Shared02.fact368 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact178 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact177 Shared03.fact208 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact179 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic178 _ _ _ _ _ Shared02.fact354 Shared02.fact401 Shared02.fact412 Shared02.fact354 Shared02.fact401 Shared02.fact412 Shared02.fact366 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact180 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact181 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic16 _ _ _ _ fact90 fact180 fact177 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact182 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic65 _ _ _ fact181 Shared02.fact417 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic65 _ _ _ fact110 Shared03.fact183 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic65 _ _ _ fact113 Shared03.fact197 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty (sp4) := by
  have h456 : Nonempty (Circle × Circle) := condition46
  let : Nonempty (Circle × Circle) := h456
  have h455 : Nonempty (sp4) := inferInstance
  exact h455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nonempty Bool := by
  have h459 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h459
  have h458 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h459
    exact (inferInstance))
  exact h458
private theorem fact187 : ¬(PreconnectedSpace (sp3)) :=
  have _h457 : Nonempty (sp4) := condition185
  have _h460 : Nonempty Bool := condition186
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h463 : Nonempty (sp4) := condition185
  have _h464 : Nonempty Bool := condition186
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact189 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic69 _ _ _ fact141 («conditional_rule.sum-locally-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact191 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic69 _ _ _ fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp4)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic69 _ _ _ fact146 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic69 _ _ _ fact147 («conditional_rule.sum-totally-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic69 _ _ _ fact149 («conditional_rule.sum-totally-separated» (X := (sp4)) (Y := (Bool)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic69 _ _ _ fact151 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic69 _ _ _ fact152 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (Bool)))
private theorem fact198 : ¬(DiscreteTopology (sp3)) :=
  propLogic69 _ _ _ fact153 («conditional_rule.sum-discrete» (X := (sp4)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic69 _ _ _ fact155 («conditional_rule.sum-punctiform» (X := (sp4)) (Y := (Bool)))
private theorem fact200 : ¬(ContractibleSpace (sp3)) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact201 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact202 : CompactSpace (sp3) :=
  propLogic65 _ _ _ fact158 Shared03.fact48 («conditional_rule.sum-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact203 : LocallyCompactSpace (sp3) :=
  propLogic65 _ _ _ fact159 Shared03.fact69 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact204 : SigmaCompactSpace (sp3) :=
  propLogic65 _ _ _ fact160 Shared03.fact79 («conditional_rule.sum-sigma-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic60 _ _ _ Shared03.fact72 («conditional_rule.sum-nowhere-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact206 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic71 _ _ _ Shared03.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h503 : Nonempty (sp4) := condition185
  have _h504 : Nonempty Bool := condition186
  propLogic125 _ _ _ fact141 Shared03.fact70 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp4)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic17 _ _ _ fact167 Shared03.fact58 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp4)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic118 _ _ _ Shared03.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact212 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ fact158 Shared03.fact48 fact170 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic69 _ _ _ fact172 («conditional_rule.sum-embeddable-in-real-line» (X := (sp4)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic69 _ _ _ fact174 («conditional_rule.sum-dim-at-most-one» (X := (sp4)) (Y := (Bool)))
private theorem fact215 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact176 Shared03.fact62 («conditional_rule.sum-finite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact216 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact178 Shared03.fact60 («conditional_rule.sum-countable-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact217 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic65 _ _ _ fact182 Shared03.fact85 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact218 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic65 _ _ _ fact183 Shared03.fact50 («conditional_rule.sum-completely-metrizable» (X := (sp4)) (Y := (Bool)))
private theorem fact219 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic65 _ _ _ fact184 Shared03.fact78 («conditional_rule.sum-separable» (X := (sp4)) (Y := (Bool)))
private theorem fact220 : ¬(PreconnectedSpace (sp7)) :=
  have _h531 : Nonempty (Circle × Circle) := condition46
  have _h532 : Nonempty Bool := condition186
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h535 : Nonempty (Circle × Circle) := condition46
  have _h536 : Nonempty Bool := condition186
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact222 : LocallyConnectedSpace (sp7) :=
  propLogic56 _ _ _ fact116 Shared03.fact70 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic32 _ _ _ fact143 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact226 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic32 _ _ _ fact136 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic32 _ _ _ fact126 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic32 _ _ _ fact148 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic32 _ _ _ fact150 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h556 : Nonempty Circle := condition45
  have _h557 : Nonempty Circle := condition45
  propLogic52 _ _ Shared01.fact166 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic32 _ _ _ fact230 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h562 : Nonempty Circle := condition45
  propLogic68 _ _ Shared02.fact386 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact233 : ¬(DiscreteTopology (sp7)) :=
  propLogic32 _ _ _ fact232 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic32 _ _ _ fact154 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact235 : ¬(ContractibleSpace (sp7)) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact236 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact237 : CompactSpace (sp7) :=
  propLogic56 _ _ _ fact133 Shared03.fact48 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : LocallyCompactSpace (sp7) :=
  propLogic56 _ _ _ fact61 Shared03.fact69 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact239 : SigmaCompactSpace (sp7) :=
  propLogic56 _ _ _ fact79 Shared03.fact79 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic21 _ _ _ Shared03.fact72 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic59 _ _ _ Shared03.fact66 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h582 : Nonempty (Circle × Circle) := condition46
  have _h583 : Nonempty Bool := condition186
  propLogic145 _ _ _ _ _ fact126 Shared03.fact73 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic1 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact244 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic23 _ _ _ fact166 Shared03.fact58 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact246 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic25 _ _ _ Shared03.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact247 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic146 _ _ _ _ _ fact133 Shared03.fact48 fact134 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic32 _ _ _ fact171 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact250 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic56 _ _ _ fact175 Shared03.fact62 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact251 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic56 _ _ _ fact177 Shared03.fact60 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact252 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic56 _ _ _ fact181 Shared03.fact85 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact253 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic56 _ _ _ fact110 Shared03.fact50 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact254 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic56 _ _ _ fact113 Shared03.fact78 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact255 : ¬(PreconnectedSpace (sp6)) :=
  have _h610 : Nonempty Bool := condition186
  have _h611 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared03.fact54 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h614 : Nonempty Bool := condition186
  have _h615 : Nonempty (Circle × Circle) := condition46
  propLogic69 _ _ _ Shared03.fact55 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : LocallyConnectedSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact70 fact116 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic115 _ _ _ Shared03.fact53 fact118 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h624 : Nonempty Bool := condition186
  have _h625 : Nonempty (Circle × Circle) := condition46
  propLogic60 _ _ _ fact136 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h628 : Nonempty Bool := condition186
  have _h629 : Nonempty (Circle × Circle) := condition46
  propLogic60 _ _ _ fact126 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h632 : Nonempty Bool := condition186
  have _h633 : Nonempty (Circle × Circle) := condition46
  propLogic60 _ _ _ fact148 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h636 : Nonempty Bool := condition186
  have _h637 : Nonempty (Circle × Circle) := condition46
  propLogic60 _ _ _ fact150 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h640 : Nonempty Bool := condition186
  have _h641 : Nonempty (Circle × Circle) := condition46
  propLogic60 _ _ _ fact230 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(DiscreteTopology (sp6)) :=
  have _h644 : Nonempty Bool := condition186
  propLogic30 _ _ fact232 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h647 : Nonempty Bool := condition186
  have _h648 : Nonempty (Circle × Circle) := condition46
  propLogic118 _ _ _ fact154 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact267 : SigmaCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact79 fact79 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : RegularSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact367 Shared02.fact367 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : RegularSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact75 fact268 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact270 : T1Space (sp6) :=
  propLogic17 _ _ _ Shared03.fact82 fact66 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h660 : Nonempty Bool := condition186
  have _h661 : Nonempty (Circle × Circle) := condition46
  propLogic118 _ _ _ fact173 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic92 _ _ _ _ _ fact267 fact269 fact270 fact271 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact273 : ¬(ContractibleSpace (sp6)) :=
  propLogic69 _ _ _ Shared03.fact56 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic116 _ _ _ Shared03.fact63 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : CompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact48 fact133 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : LocallyCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact69 fact61 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared03.fact72 fact82 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic60 _ _ _ fact162 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic88 _ _ Shared02.fact384 Shared02.fact384 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact280 : TopologyByExample.HomogeneousSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact68 fact279 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact281 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact282 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact283 : TopologyByExample.BihomogeneousSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact47 fact282 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact284 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic240 _ _ _ _ _ Shared03.fact49 fact166 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact285 : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) :=
  propLogic17 _ _ _ Shared03.fact44 fact281 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact286 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h689 : Nonempty Bool := condition186
  have _h690 : Nonempty (Circle × Circle) := condition46
  propLogic116 _ _ _ Shared03.fact76 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact287 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h693 : Nonempty Bool := condition186
  have _h694 : Nonempty (Circle × Circle) := condition46
  propLogic226 _ _ _ _ _ fact133 fact134 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact288 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h697 : Nonempty Bool := condition186
  have _h698 : Nonempty (Circle × Circle) := condition46
  propLogic118 _ _ _ fact171 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact289 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic241 _ _ _ _ _ _ _ _ Shared03.fact49 fact175 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact290 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact60 fact177 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact291 : SecondCountableTopology (sp6) :=
  propLogic17 _ _ _ Shared03.fact77 fact90 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact292 : CompletelyNormalSpace (sp6) :=
  have _h708 : Nonempty Bool := condition186
  propLogic109 _ _ _ Shared03.fact49 fact180 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic16 _ _ _ _ fact291 fact292 fact290 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp6)))
private theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact50 fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact295 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact78 fact113 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact296 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic174 _ _ Shared01.fact154 Shared01.fact154 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact298 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic89 _ _ Shared01.fact155 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact299 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h722 : Nonempty Circle := condition45
  have _h723 : Nonempty Circle := condition45
  propLogic89 _ _ Shared01.fact165 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h726 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h726
private theorem fact301 : ¬(PreconnectedSpace (sp2)) :=
  have _h727 : Nonempty TopologyByExample.OpenRigidDendrite := condition300
  have _h728 : Nonempty TopologyByExample.OpenRigidDendrite := condition300
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact302 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h731 : Nonempty TopologyByExample.OpenRigidDendrite := condition300
  have _h732 : Nonempty TopologyByExample.OpenRigidDendrite := condition300
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact303 : LocallyConnectedSpace (sp2) :=
  propLogic50 _ _ Shared02.fact172 Shared02.fact172 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact304 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact305 : T1Space (sp2) :=
  propLogic50 _ _ Shared02.fact160 Shared02.fact160 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact306 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact174 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact307 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ _ fact305 fact306 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact308 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact179 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact309 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact180 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact177 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact312 : ¬(DiscreteTopology (sp2)) :=
  propLogic52 _ _ Shared02.fact167 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact313 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact175 («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact314 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic50 _ _ Shared02.fact161 Shared02.fact161 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact315 : ¬(ContractibleSpace (sp2)) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact316 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact317 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact318 : ¬(CompactSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact146 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact319 : LocallyCompactSpace (sp2) :=
  propLogic50 _ _ Shared02.fact155 Shared02.fact155 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact320 : SigmaCompactSpace (sp2) :=
  propLogic50 _ _ Shared02.fact157 Shared02.fact157 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic52 _ _ Shared02.fact173 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact322 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic51 _ _ Shared02.fact171 Shared02.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact323 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic48 _ _ _ Shared02.fact176 Shared02.fact170 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact324 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic52 _ _ fact323 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact327 : SecondCountableTopology (sp2) :=
  propLogic50 _ _ Shared02.fact153 Shared02.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact328 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact327 fact324 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact330 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact331 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic52 _ _ Shared02.fact165 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h789 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h786 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic31 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact327 fact331 h789
  exact h786
private theorem fact333 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic50 _ _ Shared02.fact162 Shared02.fact162 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact334 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic50 _ _ Shared02.fact163 Shared02.fact163 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic50 _ _ Shared02.fact164 Shared02.fact164 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic50 _ _ Shared02.fact181 Shared02.fact181 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic50 _ _ Shared02.fact144 Shared02.fact144 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact338 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic50 _ _ Shared02.fact178 Shared02.fact178 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact339 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact340 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact341 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact342 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact343 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact344 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty TopologyByExample.WarsawCircle := by
  have h808 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h808
private theorem fact346 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h809 : Nonempty TopologyByExample.WarsawCircle := condition345
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact347 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic47 _ _ _ fact341 fact346 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact348 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic19 _ _ _ fact342 fact346 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact350 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact351 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact340 fact350 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact352 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact353 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact354 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact355 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact340 fact354 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic20 _ _ _ fact341 fact346 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact357 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact358 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact359 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact360 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact361 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact362 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact363 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact364 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic17 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact365 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact366 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact367 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact368 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic42 _ _ _ _ _ fact366 fact367 fact365 fact339 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact369 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ _ fact340 fact369 fact346 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact371 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact372 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact373 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact374 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic45 _ _ _ fact373 fact374 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.WarsawCircle) :=
  propLogic19 _ _ _ fact340 fact371 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact377 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic90 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.WarsawCircle)))
private theorem fact378 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact379 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h867 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h866 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact340 fact343 h867
  exact h866
private theorem fact381 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact382 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic54 _ _ _ _ _ fact365 fact362 fact369 fact358 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact383 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact384 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ _ _ fact383 fact375 fact362 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact385 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact386 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact387 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic16 _ _ _ _ fact375 fact386 fact384 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact388 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact389 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic27 _ _ _ fact361 fact388 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact390 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact391 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact392 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact393 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact394 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact395 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact396 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact395 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact397 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact398 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact399 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact400 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact401 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact402 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact403 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact402 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact404 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic17 _ _ _ fact401 fact403 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact405 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact406 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact407 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact408 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact409 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact410 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact411 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact412 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic258 _ _ _ _ _ _ _ fact404 fact405 fact407 fact409 fact410 fact411 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact413 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact414 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic76 _ _ _ fact392 fact413 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact415 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact416 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact417 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact419 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact402 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact420 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic17 _ _ _ fact401 fact403 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h930 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h930
private theorem fact422 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h931 : Nonempty TopologyByExample.ClosedRealRaySums.Space := condition421
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact423 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic18 _ _ _ _ _ fact408 fact420 fact419 fact422 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact424 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact425 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact426 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact427 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact428 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact429 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact430 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact431 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h946 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h945 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact428 h946
    exact h945
private theorem fact433 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic16 _ _ _ _ fact407 fact432 fact431 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact434 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic17 _ _ _ fact400 fact403 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact435 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic44 _ _ fact411 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact436 : ¬(PreconnectedSpace (sp5)) :=
  have _h953 : Nonempty unitInterval := condition1
  have _h954 : Nonempty unitInterval := condition1
  propLogic96 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact437 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h957 : Nonempty unitInterval := condition1
  have _h958 : Nonempty unitInterval := condition1
  propLogic96 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact438 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact439 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ _ Shared03.fact438 Shared03.fact445 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact440 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic52 _ _ Shared00.fact537 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact441 : ¬(DiscreteTopology (sp5)) :=
  propLogic52 _ _ Shared03.fact443 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact442 : ¬(ContractibleSpace (sp5)) :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact443 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact444 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic52 _ _ Shared00.fact533 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact445 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic1 _ _ Shared03.fact430 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp5)))
private theorem fact446 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact447 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact448 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact449 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic89 _ _ Shared00.fact536 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact450 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic4 _ _ _ Shared03.fact441 Shared03.fact443 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact451 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact452 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic1 _ _ Shared03.fact428 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact453 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29, fact28, fact30, fact31, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact34, fact35⟩, realises3⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact38, fact41, fact49, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact69, fact72, fact74, fact76, fact78, fact81, fact84, fact85, fact88, fact89, fact96, fact97, fact98, fact99, fact101, fact103, fact105, fact107, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact38) (dec_true fact41) (dec_false fact49) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact69) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_true fact81) (dec_false fact84) (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact112, fact115⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact37, fact40, fact117, fact119, fact120, fact100, fact121, fact122, fact123, fact124, fact50, fact125, fact127, fact71, fact73, fact75, fact77, fact80, fact83, fact68, fact128, fact129, fact130, fact131, fact132, fact135, fact137, fact102, fact104, fact106, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact37) (dec_true fact40) (dec_true fact117) (dec_false fact119) (dec_false fact120) (dec_false fact100) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact50) (dec_false fact125) (dec_false fact127) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_true fact80) (dec_false fact83) (dec_false fact68) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact137) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact111, fact114⟩, realises13⟩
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
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact272, fact273, fact274, fact275, fact276, fact267, fact277, fact278, fact280, fact283, fact284, fact285, fact286, fact287, fact288, fact271, fact289, fact290, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_true fact267) (dec_false fact277) (dec_false fact278) (dec_true fact280) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact271) (dec_true fact289) (dec_true fact290) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact294, fact295⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact36, fact39, fact116, fact296, fact297, fact136, fact126, fact148, fact150, fact230, fact232, fact154, fact143, fact70, fact298, fact133, fact61, fact79, fact82, fact162, fact279, fact282, fact166, fact281, fact299, fact134, fact171, fact173, fact175, fact177, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact36) (dec_true fact39) (dec_true fact116) (dec_false fact296) (dec_false fact297) (dec_false fact136) (dec_false fact126) (dec_false fact148) (dec_false fact150) (dec_false fact230) (dec_false fact232) (dec_false fact154) (dec_false fact143) (dec_false fact70) (dec_false fact298) (dec_true fact133) (dec_true fact61) (dec_true fact79) (dec_false fact82) (dec_false fact162) (dec_true fact279) (dec_true fact282) (dec_true fact166) (dec_true fact281) (dec_false fact299) (dec_false fact134) (dec_false fact171) (dec_false fact173) (dec_true fact175) (dec_true fact177) (dec_true fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact110, fact113⟩, realises99⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨fact301, fact302, fact303, fact304, fact307, fact306, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact317, fact318, fact319, fact320, fact321, fact322, fact325, fact326, fact328, fact329, fact330, fact332, fact331, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact307) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_false fact331) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact337, fact338⟩, realises114⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact340, fact342, fact343, fact347, fact348, fact349, fact351, fact352, fact355, fact356, fact350, fact357, fact358, fact344, fact339, fact359, fact364, fact365, fact368, fact370, fact371, fact372, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact340) (dec_true fact342) (dec_false fact343) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact355) (dec_false fact356) (dec_false fact350) (dec_false fact357) (dec_true fact358) (dec_false fact344) (dec_true fact339) (dec_true fact359) (dec_true fact364) (dec_true fact365) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_true fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact360, fact389⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact390, fact391, fact394, fact395, fact396, fact397, fact398, fact399, fact412, fact414, fact413, fact415, fact416, fact417, fact418, fact405, fact404, fact419, fact423, fact410, fact424, fact425, fact411, fact426, fact427, fact428, fact406, fact429, fact430, fact431, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact390) (dec_false fact391) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact412) (dec_false fact414) (dec_false fact413) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact405) (dec_true fact404) (dec_true fact419) (dec_false fact423) (dec_false fact410) (dec_false fact424) (dec_false fact425) (dec_false fact411) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact406) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_true fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact434, fact435⟩, realises161⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨fact436, fact437, Shared03.fact427, fact438, fact439, Shared03.fact445, Shared03.fact440, Shared03.fact447, Shared03.fact454, fact440, fact441, Shared03.fact432, Shared03.fact412, fact442, fact443, Shared03.fact398, Shared03.fact425, Shared03.fact437, fact444, Shared03.fact420, fact445, fact446, fact447, fact448, fact449, Shared03.fact422, Shared03.fact408, Shared03.fact407, Shared03.fact410, Shared03.fact405, Shared03.fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false fact436) (dec_false fact437) (dec_true Shared03.fact427) (dec_false fact438) (dec_false fact439) (dec_false Shared03.fact445) (dec_false Shared03.fact440) (dec_false Shared03.fact447) (dec_false Shared03.fact454) (dec_false fact440) (dec_false fact441) (dec_false Shared03.fact432) (dec_true Shared03.fact412) (dec_false fact442) (dec_false fact443) (dec_true Shared03.fact398) (dec_true Shared03.fact425) (dec_true Shared03.fact437) (dec_false fact444) (dec_false Shared03.fact420) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true Shared03.fact422) (dec_true Shared03.fact408) (dec_true Shared03.fact407) (dec_true Shared03.fact410) (dec_true Shared03.fact405) (dec_true Shared03.fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨Shared03.fact402, Shared03.fact435⟩, realises164⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact414, Shared02.fact88, Shared03.fact426, fact450, fact451, Shared03.fact444, Shared03.fact439, Shared03.fact446, Shared03.fact453, Shared00.fact537, Shared03.fact443, Shared03.fact431, Shared03.fact411, Shared00.fact523, Shared03.fact413, Shared03.fact397, Shared03.fact424, Shared03.fact436, Shared00.fact533, Shared03.fact419, Shared03.fact428, fact452, Shared03.fact433, fact453, Shared00.fact536, Shared03.fact421, Shared03.fact403, Shared03.fact406, Shared03.fact409, Shared03.fact404, Shared03.fact450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact414) (dec_true Shared02.fact88) (dec_true Shared03.fact426) (dec_false fact450) (dec_false fact451) (dec_false Shared03.fact444) (dec_false Shared03.fact439) (dec_false Shared03.fact446) (dec_false Shared03.fact453) (dec_false Shared00.fact537) (dec_false Shared03.fact443) (dec_false Shared03.fact431) (dec_true Shared03.fact411) (dec_true Shared00.fact523) (dec_true Shared03.fact413) (dec_true Shared03.fact397) (dec_true Shared03.fact424) (dec_true Shared03.fact436) (dec_false Shared00.fact533) (dec_false Shared03.fact419) (dec_false Shared03.fact428) (dec_false fact452) (dec_false Shared03.fact433) (dec_false fact453) (dec_false Shared00.fact536) (dec_true Shared03.fact421) (dec_true Shared03.fact403) (dec_true Shared03.fact406) (dec_true Shared03.fact409) (dec_true Shared03.fact404) (dec_true Shared03.fact450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact401, Shared03.fact434⟩, realises165⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
