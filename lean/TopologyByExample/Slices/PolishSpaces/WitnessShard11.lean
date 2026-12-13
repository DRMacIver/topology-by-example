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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesExamples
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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)
private noncomputable abbrev sp2 := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp3 := (ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp4 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp5 := (ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private noncomputable abbrev sp7 := (ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp8 := (ℝ) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp9 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h4 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp3)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := condition0
  have _h5 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact4 : LocallyConnectedSpace (sp3) :=
  propLogic58 _ _ _ Shared01.fact422 Shared01.fact423 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic61 _ _ _ Shared01.fact408 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact399 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact458 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact462 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact470 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact437 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact13 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ Shared01.fact397 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact433 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact15 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact17 : ¬(CompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact371 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact18 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact418 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact19 : SigmaCompactSpace (sp3) :=
  propLogic58 _ _ _ Shared01.fact450 Shared01.fact451 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact426 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic64 _ _ _ Shared01.fact416 Shared00.fact336 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h48 : Nonempty (ℕ → unitInterval) := condition0
  have _h49 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic258 _ _ _ _ _ Shared00.fact234 Shared01.fact418 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact24 : SecondCountableTopology (sp3) :=
  propLogic58 _ _ _ Shared01.fact441 Shared01.fact445 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact25 : T2Space (sp3) :=
  propLogic58 _ _ _ Shared01.fact453 Shared01.fact454 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic98 _ _ _ _ _ fact19 fact24 fact25 fact18 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact435 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic61 _ _ _ Shared00.fact224 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h66 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h63 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact24 fact29 h66
  exact h63
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact395 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact394 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact392 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact464 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic58 _ _ _ Shared01.fact377 Shared01.fact378 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic58 _ _ _ Shared01.fact448 Shared01.fact444 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact385 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact432 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty (sp2) := by
  have h85 : Nonempty (ℕ → unitInterval) := condition0
  let : Nonempty (ℕ → unitInterval) := h85
  have h86 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  let : Nonempty TopologyByExample.RationalTangentDisc := h86
  have h84 : Nonempty (sp2) := inferInstance
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty TopologyByExample.CombSpace := by
  have h88 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h88
private theorem fact41 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h87 : Nonempty (sp2) := condition39
  have _h89 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact1 («conditional_rule.product-locally-connected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact42 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  have _h92 : Nonempty (sp2) := condition39
  have _h93 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic56 _ _ _ Shared03.fact4 («conditional_rule.product-biconnected-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic56 _ _ _ Shared03.fact29 («conditional_rule.product-has-dispersion-point-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h98 : Nonempty (sp2) := condition39
  have _h99 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact44 («conditional_rule.product-totally-path-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h102 : Nonempty (sp2) := condition39
  have _h103 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact39 («conditional_rule.product-totally-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h106 : Nonempty (sp2) := condition39
  have _h107 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact45 («conditional_rule.product-totally-separated» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h110 : Nonempty (sp2) := condition39
  have _h111 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h114 : Nonempty (sp2) := condition39
  have _h115 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic50 _ _ _ Shared03.fact42 («conditional_rule.product-scattered» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  have _h118 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic84 _ _ Shared01.fact398 («conditional_rule.product-discrete-first-factor» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h121 : Nonempty (sp2) := condition39
  have _h122 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic56 _ _ _ Shared03.fact40 («conditional_rule.product-punctiform-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h125 : Nonempty (sp2) := condition39
  have _h126 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact409 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact53 : ContractibleSpace (sp2) :=
  propLogic58 _ _ _ Shared00.fact213 fact52 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ContractibleSpace (sp0) :=
  propLogic48 _ _ _ fact53 Shared03.fact11 («conditional_rule.product-contractible» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic120 _ _ _ Shared01.fact407 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(CompactSpace (sp0)) :=
  have _h135 : Nonempty (sp2) := condition39
  have _h136 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic51 _ _ _ Shared01.fact372 («conditional_rule.product-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(LocallyCompactSpace (sp0)) :=
  have _h139 : Nonempty (sp2) := condition39
  have _h140 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact419 («conditional_rule.product-locally-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact452 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared01.fact428 Shared03.fact37 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic50 _ _ _ Shared03.fact30 («conditional_rule.product-has-isolated-point» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h150 : Nonempty (sp2) := condition39
  have _h151 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic51 _ _ _ Shared01.fact466 («conditional_rule.product-weakly-locally-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic121 _ _ _ fact61 fact59 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact64 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared01.fact446 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared01.fact455 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic98 _ _ _ _ _ fact58 fact64 fact65 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h165 : Nonempty (sp2) := condition39
  have _h166 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic56 _ _ _ Shared03.fact41 («conditional_rule.product-rigid-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h169 : Nonempty (sp2) := condition39
  have _h170 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic238 _ _ _ _ _ Shared03.fact5 Shared03.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h173 : Nonempty (sp2) := condition39
  have _h174 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic124 _ _ _ Shared01.fact460 Shared03.fact44 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h177 : Nonempty (sp2) := condition39
  have _h178 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact396 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h181 : Nonempty (sp2) := condition39
  have _h182 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact405 («conditional_rule.product-finite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h185 : Nonempty (sp2) := condition39
  have _h186 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact393 («conditional_rule.product-countable-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h189 : Nonempty (sp2) := condition39
  have _h190 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic120 _ _ _ Shared01.fact465 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact379 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact449 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic121 _ _ _ Shared01.fact466 Shared01.fact428 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic98 _ _ _ _ _ Shared01.fact452 Shared01.fact446 Shared01.fact455 Shared01.fact419 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact81 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h205 : Nonempty (ℕ → unitInterval) := condition0
  have _h206 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic147 _ _ _ _ _ Shared00.fact205 Shared00.fact231 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty (sp3) := by
  have h210 : Nonempty (ℕ → unitInterval) := condition0
  let : Nonempty (ℕ → unitInterval) := h210
  have h209 : Nonempty (sp3) := inferInstance
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty Bool := by
  have h213 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h213
  have h212 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h213
    exact (inferInstance))
  exact h212
private theorem fact84 : ¬(PreconnectedSpace (sp1)) :=
  have _h211 : Nonempty (sp3) := condition82
  have _h214 : Nonempty Bool := condition83
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact85 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h217 : Nonempty (sp3) := condition82
  have _h218 : Nonempty Bool := condition83
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact86 : LocallyConnectedSpace (sp1) :=
  propLogic48 _ _ _ fact4 Shared02.fact193 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact88 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic51 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact88 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact90 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact91 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact92 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic51 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact95 : ¬(DiscreteTopology (sp1)) :=
  propLogic51 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic51 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact97 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact99 : ¬(CompactSpace (sp1)) :=
  propLogic51 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact100 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact101 : SigmaCompactSpace (sp1) :=
  propLogic48 _ _ _ fact19 Shared03.fact332 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact103 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic110 _ _ _ Shared03.fact316 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact104 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h257 : Nonempty (sp3) := condition82
  have _h258 : Nonempty Bool := condition83
  propLogic191 _ _ _ _ _ fact9 Shared02.fact199 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic196 _ _ _ _ _ _ _ _ _ _ fact36 Shared03.fact328 fact21 Shared03.fact306 fact26 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact202 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact109 : SecondCountableTopology (sp1) :=
  propLogic48 _ _ _ fact24 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic51 _ _ _ fact29 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h273 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h268 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact109 fact110 h273
  exact h268
private theorem fact112 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact32 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact33 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic51 _ _ _ fact34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact116 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic48 _ _ _ fact35 Shared03.fact307 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact117 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic48 _ _ _ fact36 Shared03.fact328 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty ℕ := by
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  have h287 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h288
    exact (inferInstance))
  exact h287
private theorem fact119 : ¬(PreconnectedSpace (sp4)) :=
  have _h289 : Nonempty ℕ := condition118
  have _h290 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic61 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h293 : Nonempty ℕ := condition118
  have _h294 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic61 _ _ _ Shared02.fact15 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact121 : LocallyConnectedSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact343 Shared01.fact423 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact122 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  have _h299 : Nonempty ℕ := condition118
  have _h300 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic96 _ _ _ Shared00.fact118 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic96 _ _ _ Shared02.fact43 («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h305 : Nonempty ℕ := condition118
  have _h306 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic57 _ _ _ Shared01.fact403 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h309 : Nonempty ℕ := condition118
  have _h310 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic57 _ _ _ Shared00.fact352 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact126 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h313 : Nonempty ℕ := condition118
  have _h314 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic57 _ _ _ Shared00.fact353 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h317 : Nonempty ℕ := condition118
  have _h318 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic57 _ _ _ Shared00.fact355 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h321 : Nonempty ℕ := condition118
  have _h322 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic57 _ _ _ Shared00.fact349 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact129 : ¬(DiscreteTopology (sp4)) :=
  have _h325 : Nonempty ℕ := condition118
  propLogic84 _ _ Shared01.fact402 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact130 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h328 : Nonempty ℕ := condition118
  have _h329 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic97 _ _ _ Shared00.fact347 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact131 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  have _h332 : Nonempty ℕ := condition118
  have _h333 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic97 _ _ _ Shared00.fact330 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact132 : ¬(ContractibleSpace (sp4)) :=
  propLogic61 _ _ _ Shared00.fact123 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic96 _ _ _ Shared02.fact34 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact134 : ¬(CompactSpace (sp4)) :=
  have _h340 : Nonempty ℕ := condition118
  have _h341 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic61 _ _ _ Shared02.fact4 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact135 : ¬(LocallyCompactSpace (sp4)) :=
  have _h344 : Nonempty ℕ := condition118
  have _h345 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic97 _ _ _ Shared01.fact418 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : SigmaCompactSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact364 Shared01.fact451 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic64 _ _ _ Shared02.fact354 Shared01.fact427 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic57 _ _ _ Shared00.fact336 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact140 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h354 : Nonempty ℕ := condition118
  have _h355 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared01.fact384 fact139 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h360 : Nonempty ℕ := condition118
  have _h361 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared02.fact55 Shared01.fact384 Shared01.fact445 fact139 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact144 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h366 : Nonempty ℕ := condition118
  have _h367 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic96 _ _ _ Shared01.fact140 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : SecondCountableTopology (sp4) :=
  propLogic60 _ _ _ Shared02.fact24 Shared01.fact445 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h373 : Nonempty ℕ := condition118
  have _h374 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic97 _ _ _ Shared00.fact327 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h376 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h369 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact145 fact146 h376
  exact h369
private theorem fact148 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h378 : Nonempty ℕ := condition118
  have _h379 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic97 _ _ _ Shared00.fact325 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact149 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic212 _ _ _ _ _ _ _ _ Shared02.fact3 Shared00.fact328 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact150 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact315 Shared00.fact324 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact151 : NormalSpace (sp4) :=
  have _h387 : Nonempty ℕ := condition118
  propLogic213 _ _ _ Shared02.fact3 Shared00.fact344 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic17 _ _ _ fact151 fact149 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact7 Shared01.fact378 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact154 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic60 _ _ _ Shared02.fact55 Shared01.fact444 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic42 _ _ _ Shared01.fact400 Shared01.fact402 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared00.fact330 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h403 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h402 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic260 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared01.fact384 Shared01.fact444 Shared00.fact327 h403
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty Circle := by
  have h406 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h407 : Nonempty Circle := condition160
  let : Nonempty Circle := h407
  have h405 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty ℝ := by
  have h409 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h409
private theorem fact163 : ¬(PreconnectedSpace (sp6)) :=
  have _h408 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition161
  have _h410 : Nonempty ℝ := condition162
  propLogic59 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h413 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition161
  have _h414 : Nonempty ℝ := condition162
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact165 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic51 _ _ _ Shared03.fact377 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact166 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact167 : T1Space (sp6) :=
  propLogic48 _ _ _ Shared03.fact393 Shared03.fact174 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact168 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact169 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic21 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact174 : ¬(DiscreteTopology (sp6)) :=
  propLogic50 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact175 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact176 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic48 _ _ _ Shared03.fact362 Shared03.fact172 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact177 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact178 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact179 : ¬(CompactSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact180 : LocallyCompactSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact376 Shared03.fact109 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact181 : SigmaCompactSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact386 Shared03.fact134 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact182 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic50 _ _ _ Shared03.fact121 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic54 _ _ _ Shared03.fact373 Shared03.fact107 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact184 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h455 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition161
  have _h456 : Nonempty ℝ := condition162
  propLogic149 _ _ _ Shared03.fact377 Shared03.fact112 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact185 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic1 _ _ _ Shared03.fact341 Shared03.fact169 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact188 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact125 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact189 : SecondCountableTopology (sp6) :=
  propLogic48 _ _ _ Shared03.fact383 Shared03.fact117 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact190 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic51 _ _ _ Shared03.fact357 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h471 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h466 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact189 fact190 h471
  exact h466
private theorem fact192 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact353 Shared03.fact170 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact359 Shared03.fact171 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact194 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact351 Shared03.fact92 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact407 Shared03.fact175 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact339 Shared03.fact88 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact197 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic48 _ _ _ Shared03.fact384 Shared03.fact131 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact198 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty (ℕ → Bool) := by
  have h486 : Nonempty (ℕ → Bool) := inferInstance
  exact h486
private theorem fact200 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h485 : Nonempty ℝ := condition162
  have _h487 : Nonempty (ℕ → Bool) := condition199
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact201 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h490 : Nonempty ℝ := condition162
  have _h491 : Nonempty (ℕ → Bool) := condition199
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact202 : ¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared03.fact324 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact203 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact200 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact204 : T1Space ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact174 Shared03.fact392 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact206 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic21 _ _ _ fact204 fact205 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact207 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact208 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact209 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared03.fact380 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact211 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared03.fact354 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact212 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact213 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact172 Shared03.fact361 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact214 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact215 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact200 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact216 : ¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact217 : LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact109 Shared03.fact320 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact218 : SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact134 Shared03.fact331 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared01.fact297 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact220 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared03.fact107 Shared03.fact372 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h532 : Nonempty ℝ := condition162
  have _h533 : Nonempty (ℕ → Bool) := condition199
  propLogic234 _ _ _ Shared03.fact112 Shared03.fact324 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact223 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared03.fact169 Shared03.fact311 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact225 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared01.fact300 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h544 : Nonempty (ℕ → Bool) := condition199
  propLogic167 _ _ _ _ _ Shared03.fact96 Shared03.fact106 Shared03.fact304 Shared03.fact85 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact227 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact91 Shared03.fact349 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact228 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact170 Shared03.fact352 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact229 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact171 Shared03.fact358 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact230 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact92 Shared03.fact350 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact231 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact175 Shared03.fact406 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact88 Shared03.fact308 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact233 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic58 _ _ _ Shared03.fact131 Shared03.fact329 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty TopologyByExample.MetricFan := by
  have h562 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h562
private theorem fact235 : ¬(PreconnectedSpace (sp5)) :=
  have _h561 : Nonempty ℝ := condition162
  have _h563 : Nonempty TopologyByExample.MetricFan := condition234
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact236 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h566 : Nonempty ℝ := condition162
  have _h567 : Nonempty TopologyByExample.MetricFan := condition234
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact237 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact244 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact238 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact239 : T1Space (sp5) :=
  propLogic58 _ _ _ Shared03.fact174 Shared02.fact236 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact241 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic21 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact242 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact243 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact246 : ¬(DiscreteTopology (sp5)) :=
  propLogic57 _ _ _ Shared02.fact232 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact247 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact248 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic58 _ _ _ Shared03.fact172 Shared02.fact240 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact249 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact250 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact251 : ¬(CompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact219 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact252 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact213 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact253 : SigmaCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact134 Shared02.fact252 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact245 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic62 _ _ _ Shared02.fact241 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h608 : Nonempty ℝ := condition162
  have _h609 : Nonempty TopologyByExample.MetricFan := condition234
  propLogic234 _ _ _ Shared03.fact112 Shared02.fact244 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic148 _ _ _ _ _ _ _ Shared03.fact117 Shared02.fact234 Shared02.fact220 Shared02.fact232 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic97 _ _ _ Shared02.fact250 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h620 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h619 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic232 (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact167 Shared02.fact243 Shared03.fact85 Shared02.fact219 h620
    exact h619
private theorem fact262 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic58 _ _ _ Shared03.fact91 Shared02.fact237 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact263 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact170 Shared02.fact231 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact264 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact171 Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact265 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact92 Shared02.fact227 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact266 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact175 Shared02.fact256 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact267 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact88 Shared02.fact222 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact268 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact131 Shared02.fact251 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact269 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h636 : Nonempty ℝ := condition162
  have _h637 : Nonempty ℕ := condition118
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h640 : Nonempty ℝ := condition162
  have _h641 : Nonempty ℕ := condition118
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact271 : LocallyConnectedSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact112 Shared02.fact343 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact269 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact273 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact174 Shared02.fact30 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ))) :=
  propLogic21 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact276 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact277 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact278 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ)))
private theorem fact280 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact281 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic61 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ)))
private theorem fact282 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact172 Shared02.fact328 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ)))
private theorem fact283 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact284 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact285 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic57 _ _ _ Shared02.fact4 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact286 : LocallyCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact109 Shared02.fact344 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact287 : SigmaCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact134 Shared02.fact364 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic57 _ _ _ Shared02.fact354 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact289 : TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ)) :=
  propLogic62 _ _ _ Shared02.fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h682 : Nonempty ℝ := condition162
  have _h683 : Nonempty ℕ := condition118
  propLogic170 _ _ _ _ _ Shared03.fact136 Shared02.fact39 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact292 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic60 _ _ _ Shared03.fact169 Shared00.fact129 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact294 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared01.fact140 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h694 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder)))
    have h693 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := propLogic232 (CompactSpace ℕ) (CompactSpace ℝ) (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact167 Shared00.fact147 Shared03.fact85 Shared02.fact4 h694
    exact h693
private theorem fact296 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact91 Shared02.fact23 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ)))
private theorem fact297 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact170 Shared02.fact319 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ)))
private theorem fact298 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact171 Shared02.fact325 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact299 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact92 Shared02.fact315 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact300 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact175 Shared02.fact373 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact88 Shared02.fact7 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact302 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic58 _ _ _ Shared03.fact131 Shared02.fact55 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h712 : Nonempty (ℕ → Bool) := condition199
  let : Nonempty (ℕ → Bool) := h712
  have h713 : Nonempty ℕ := condition118
  let : Nonempty ℕ := h713
  have h711 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h711
private theorem fact304 : ¬(PreconnectedSpace (sp8)) :=
  have _h710 : Nonempty ℝ := condition162
  have _h714 : Nonempty ((ℕ → Bool) × (ℕ)) := condition303
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact305 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h717 : Nonempty ℝ := condition162
  have _h718 : Nonempty ((ℕ → Bool) × (ℕ)) := condition303
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact306 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic154 _ _ _ Shared01.fact295 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact307 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact308 : T1Space (sp8) :=
  propLogic153 _ _ _ Shared03.fact174 Shared01.fact283 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact309 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact310 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic21 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact311 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact312 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic154 _ _ _ Shared01.fact303 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact315 : ¬(DiscreteTopology (sp8)) :=
  propLogic154 _ _ _ Shared01.fact280 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact316 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic152 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact317 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic153 _ _ _ Shared03.fact172 Shared01.fact289 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact318 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact320 : ¬(CompactSpace (sp8)) :=
  propLogic154 _ _ _ Shared02.fact377 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact321 : LocallyCompactSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact109 Shared02.fact388 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact322 : SigmaCompactSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact134 Shared02.fact397 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic154 _ _ _ Shared01.fact299 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact324 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic203 _ _ _ Shared03.fact107 Shared02.fact385 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h759 : Nonempty ℝ := condition162
  have _h760 : Nonempty ((ℕ → Bool) × (ℕ)) := condition303
  propLogic234 _ _ _ Shared03.fact112 Shared01.fact295 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic34 _ _ _ Shared03.fact169 Shared01.fact274 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact329 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic166 _ _ _ Shared01.fact301 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h771 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)))
    have h770 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic261 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact167 Shared01.fact291 Shared03.fact85 Shared02.fact377 h771
    exact h770
private theorem fact331 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic153 _ _ _ Shared03.fact91 Shared01.fact284 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact332 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact170 Shared01.fact279 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact171 Shared01.fact285 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact92 Shared01.fact275 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact335 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact175 Shared01.fact314 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact336 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact88 Shared02.fact380 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact337 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic153 _ _ _ Shared03.fact131 Shared02.fact394 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h789 : Nonempty (ℕ → Bool) := condition199
  let : Nonempty (ℕ → Bool) := h789
  have h788 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h788
private theorem fact339 : ¬(PreconnectedSpace (sp9)) :=
  have _h787 : Nonempty ℝ := condition162
  have _h790 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition338
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h793 : Nonempty ℝ := condition162
  have _h794 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition338
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact341 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic154 _ _ _ Shared00.fact430 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact342 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact343 : T1Space (sp9) :=
  propLogic153 _ _ _ Shared03.fact174 Shared00.fact427 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact344 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact345 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic21 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact346 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact347 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact349 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact350 : ¬(DiscreteTopology (sp9)) :=
  propLogic152 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact351 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact352 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic153 _ _ _ Shared03.fact172 Shared00.fact423 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact353 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact354 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact355 : ¬(CompactSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact356 : LocallyCompactSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact109 Shared00.fact429 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact357 : SigmaCompactSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact134 Shared00.fact433 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact358 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic152 _ _ _ Shared03.fact121 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact359 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic155 _ _ _ Shared00.fact424 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact360 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h835 : Nonempty ℝ := condition162
  have _h836 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition338
  propLogic234 _ _ _ Shared03.fact112 Shared00.fact430 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact362 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic34 _ _ _ Shared03.fact169 Shared00.fact416 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact363 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact364 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic157 _ _ _ Shared03.fact125 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h847 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)))
    have h846 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic261 (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact167 Shared00.fact428 Shared03.fact85 Shared00.fact411 h847
    exact h846
private theorem fact366 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic153 _ _ _ Shared03.fact91 Shared00.fact420 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact367 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact170 Shared00.fact418 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact171 Shared00.fact421 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact369 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact92 Shared00.fact417 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact370 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact175 Shared00.fact435 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact371 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact88 Shared00.fact412 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact372 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic153 _ _ _ Shared03.fact131 Shared00.fact432 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h865 : Nonempty ℕ := condition118
  let : Nonempty ℕ := h865
  have h864 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h864
private theorem fact374 : ¬(PreconnectedSpace (sp7)) :=
  have _h863 : Nonempty ℝ := condition162
  have _h866 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition373
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact375 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h869 : Nonempty ℝ := condition162
  have _h870 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition373
  propLogic59 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact376 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic154 _ _ _ Shared02.fact352 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact378 : T1Space (sp7) :=
  propLogic153 _ _ _ Shared03.fact174 Shared02.fact339 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact379 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact380 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic21 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact381 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact382 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact140 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact383 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact384 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact128 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact385 : ¬(DiscreteTopology (sp7)) :=
  propLogic152 _ _ _ Shared03.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact386 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact123 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact387 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic153 _ _ _ Shared03.fact172 Shared02.fact330 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact388 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact389 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact390 : ¬(CompactSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact85 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact391 : LocallyCompactSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact109 Shared02.fact348 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact392 : SigmaCompactSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact134 Shared02.fact365 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact393 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic152 _ _ _ Shared03.fact121 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact394 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic155 _ _ _ Shared02.fact333 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact395 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h911 : Nonempty ℝ := condition162
  have _h912 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition373
  propLogic234 _ _ _ Shared03.fact112 Shared02.fact352 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact396 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact395 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact397 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic148 _ _ _ _ _ _ _ Shared03.fact117 Shared02.fact337 Shared02.fact360 Shared02.fact323 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact398 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact399 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic157 _ _ _ Shared03.fact125 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h923 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h922 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic261 (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact167 Shared02.fact340 Shared03.fact85 Shared02.fact308 h923
    exact h922
private theorem fact401 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic153 _ _ _ Shared03.fact91 Shared02.fact324 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact402 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact170 Shared02.fact321 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact403 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact171 Shared02.fact327 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact404 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact92 Shared02.fact317 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact405 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact175 Shared02.fact375 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact88 Shared02.fact314 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact407 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic153 _ _ _ Shared03.fact131 Shared02.fact362 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
-- 0010000000000000010000000000000: sum(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact26, fact27, fact28, fact30, fact29, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (131076 : Nat).testBit i.val) :=
  Core.mk_realises 131076 (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact30) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131076 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact35, fact36⟩, realises12⟩
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨fact37, fact38, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact62, fact63, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true fact37) (dec_true fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact75, fact76⟩, realises14⟩
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared01.fact385, Shared01.fact432, Shared01.fact424, Shared01.fact369, Shared01.fact413, Shared01.fact460, Shared01.fact459, Shared01.fact463, Shared01.fact471, Shared01.fact438, Shared01.fact398, Shared01.fact434, Shared01.fact409, fact53, Shared01.fact407, Shared01.fact372, Shared01.fact419, Shared01.fact452, Shared01.fact428, Shared01.fact417, fact77, fact78, fact79, fact80, Shared01.fact436, fact81, Shared01.fact404, Shared01.fact396, Shared01.fact405, Shared01.fact393, Shared01.fact465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared01.fact385) (dec_true Shared01.fact432) (dec_true Shared01.fact424) (dec_false Shared01.fact369) (dec_false Shared01.fact413) (dec_false Shared01.fact460) (dec_false Shared01.fact459) (dec_false Shared01.fact463) (dec_false Shared01.fact471) (dec_false Shared01.fact438) (dec_false Shared01.fact398) (dec_false Shared01.fact434) (dec_false Shared01.fact409) (dec_true fact53) (dec_false Shared01.fact407) (dec_false Shared01.fact372) (dec_false Shared01.fact419) (dec_true Shared01.fact452) (dec_false Shared01.fact428) (dec_false Shared01.fact417) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false Shared01.fact436) (dec_false fact81) (dec_false Shared01.fact404) (dec_false Shared01.fact396) (dec_false Shared01.fact405) (dec_false Shared01.fact393) (dec_false Shared01.fact465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared01.fact379, Shared01.fact449⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact84, fact85, fact86, fact87, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact88, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact110, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact88) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact116, fact117⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact140, fact141, fact142, fact143, fact144, fact147, fact146, fact148, fact149, fact150, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact147) (dec_false fact146) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_true fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact153, fact154⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared01.fact384, Shared01.fact383, Shared01.fact423, fact155, fact156, Shared01.fact403, Shared00.fact352, Shared00.fact353, Shared00.fact355, Shared00.fact349, Shared01.fact402, Shared00.fact347, Shared00.fact330, fact52, Shared01.fact406, Shared01.fact371, Shared01.fact418, Shared01.fact451, Shared01.fact427, Shared00.fact336, fact139, fact157, Shared01.fact443, fact158, Shared00.fact348, fact159, Shared00.fact327, Shared00.fact325, Shared00.fact328, Shared00.fact324, Shared00.fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared01.fact384) (dec_true Shared01.fact383) (dec_true Shared01.fact423) (dec_false fact155) (dec_false fact156) (dec_false Shared01.fact403) (dec_false Shared00.fact352) (dec_false Shared00.fact353) (dec_false Shared00.fact355) (dec_false Shared00.fact349) (dec_false Shared01.fact402) (dec_false Shared00.fact347) (dec_false Shared00.fact330) (dec_true fact52) (dec_false Shared01.fact406) (dec_false Shared01.fact371) (dec_false Shared01.fact418) (dec_true Shared01.fact451) (dec_false Shared01.fact427) (dec_false Shared00.fact336) (dec_false fact139) (dec_false fact157) (dec_false Shared01.fact443) (dec_false fact158) (dec_false Shared00.fact348) (dec_false fact159) (dec_false Shared00.fact327) (dec_false Shared00.fact325) (dec_true Shared00.fact328) (dec_true Shared00.fact324) (dec_true Shared00.fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared01.fact378, Shared01.fact444⟩, realises73⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact163, fact164, fact165, fact166, fact169, fact168, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact191, fact190, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact168) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_false fact190) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact196, fact197⟩, realises143⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact96, Shared03.fact95, Shared03.fact112, Shared03.fact166, Shared03.fact173, Shared03.fact138, Shared03.fact136, Shared03.fact140, Shared03.fact144, Shared03.fact128, Shared03.fact99, Shared03.fact123, Shared03.fact172, fact198, Shared03.fact97, Shared03.fact85, Shared03.fact109, Shared03.fact134, Shared03.fact121, Shared03.fact107, Shared03.fact106, Shared03.fact105, Shared03.fact169, Shared03.fact104, Shared03.fact125, Shared03.fact167, Shared03.fact91, Shared03.fact170, Shared03.fact171, Shared03.fact92, Shared03.fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact96) (dec_true Shared03.fact95) (dec_true Shared03.fact112) (dec_false Shared03.fact166) (dec_false Shared03.fact173) (dec_false Shared03.fact138) (dec_false Shared03.fact136) (dec_false Shared03.fact140) (dec_false Shared03.fact144) (dec_false Shared03.fact128) (dec_false Shared03.fact99) (dec_false Shared03.fact123) (dec_true Shared03.fact172) (dec_true fact198) (dec_false Shared03.fact97) (dec_false Shared03.fact85) (dec_true Shared03.fact109) (dec_true Shared03.fact134) (dec_false Shared03.fact121) (dec_false Shared03.fact107) (dec_true Shared03.fact106) (dec_true Shared03.fact105) (dec_true Shared03.fact169) (dec_true Shared03.fact104) (dec_false Shared03.fact125) (dec_true Shared03.fact167) (dec_true Shared03.fact91) (dec_true Shared03.fact170) (dec_true Shared03.fact171) (dec_true Shared03.fact92) (dec_true Shared03.fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact88, Shared03.fact131⟩, realises184⟩
-- 0000000000001000110000100011111: sum(real-line, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) := ⟨fact200, fact201, fact202, fact203, fact206, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  Core.mk_realises 2084769792 (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact206) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact232, fact233⟩, realises212⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact235, fact236, fact237, fact238, fact241, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact267, fact268⟩, realises217⟩
-- 0010000000001000110100100111111: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) := ⟨fact269, fact270, fact271, fact272, fact275, fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  Core.mk_realises 2118848516 (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact275) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, ⟨fact301, fact302⟩, realises218⟩
-- 0000000000001000110000100111111: sum(real-line, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact304, fact305, fact306, fact307, fact310, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  Core.mk_realises 2118324224 (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact309) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact336, fact337⟩, realises220⟩
-- 0000000000001000110100100111111: sum(real-line, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) := ⟨fact339, fact340, fact341, fact342, fact345, fact344, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  Core.mk_realises 2118848512 (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact371, fact372⟩, realises221⟩
-- 0000000000001000110100000111111: sum(real-line, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(PreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact374, fact375, fact376, fact377, fact380, fact379, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  Core.mk_realises 2114654208 (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact380) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact406, fact407⟩, realises222⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
