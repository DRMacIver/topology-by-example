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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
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
private noncomputable abbrev sp4 := (ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))
private noncomputable abbrev sp5 := (ℕ) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp6 := (ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private noncomputable abbrev sp8 := (ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp9 := (ℝ) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp10 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))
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
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact4 : LocallyConnectedSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact286 Shared03.fact287 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic43 _ _ _ Shared02.fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact269 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact326 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact330 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact336 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact305 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact13 : ¬(DiscreteTopology (sp3)) :=
  propLogic43 _ _ _ Shared03.fact262 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact301 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact15 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact17 : ¬(CompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact236 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact18 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact282 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact19 : SigmaCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact292 Shared03.fact315 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact294 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic40 _ _ _ Shared03.fact280 Shared01.fact272 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h48 : Nonempty (ℕ → unitInterval) := condition0
  have _h49 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic251 _ _ _ _ _ Shared02.fact197 Shared03.fact282 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact24 : SecondCountableTopology (sp3) :=
  propLogic38 _ _ _ Shared03.fact248 Shared03.fact310 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact25 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic44 _ _ _ Shared01.fact281 («conditional_rule.sum-open-orbits» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic96 _ _ _ fact24 fact25 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact303 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic43 _ _ _ Shared02.fact191 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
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
  have h63 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact24 fact29 h66
  exact h63
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact258 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact257 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact231 Shared03.fact232 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact313 Shared03.fact309 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact245 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact300 Shared02.fact92 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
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
  propLogic48 _ _ _ Shared02.fact82 («conditional_rule.product-locally-connected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact42 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic116 _ _ _ Shared03.fact317 Shared02.fact85 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h96 : Nonempty (sp2) := condition39
  have _h97 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic48 _ _ _ Shared02.fact99 («conditional_rule.product-totally-path-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h100 : Nonempty (sp2) := condition39
  have _h101 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic48 _ _ _ Shared02.fact94 («conditional_rule.product-totally-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h104 : Nonempty (sp2) := condition39
  have _h105 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic48 _ _ _ Shared02.fact100 («conditional_rule.product-totally-separated» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h108 : Nonempty (sp2) := condition39
  have _h109 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic48 _ _ _ Shared02.fact101 («conditional_rule.product-zero-dimensional» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h112 : Nonempty (sp2) := condition39
  have _h113 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic48 _ _ _ Shared02.fact97 («conditional_rule.product-scattered» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  have _h116 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic80 _ _ Shared03.fact263 («conditional_rule.product-discrete-first-factor» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h119 : Nonempty (sp2) := condition39
  have _h120 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic105 _ _ _ Shared02.fact95 («conditional_rule.product-punctiform-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h123 : Nonempty (sp2) := condition39
  have _h124 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact234 Shared03.fact322 Shared03.fact281 Shared02.fact94 («conditional_rule.product-cds-polish-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact53 : ContractibleSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact293 fact52 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ContractibleSpace (sp0) :=
  propLogic46 _ _ _ fact53 Shared02.fact69 («conditional_rule.product-contractible» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic117 _ _ _ Shared03.fact277 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(CompactSpace (sp0)) :=
  have _h133 : Nonempty (sp2) := condition39
  have _h134 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic49 _ _ _ Shared03.fact239 («conditional_rule.product-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(LocallyCompactSpace (sp0)) :=
  have _h137 : Nonempty (sp2) := condition39
  have _h138 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared03.fact283 («conditional_rule.product-locally-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact316 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared03.fact296 Shared02.fact91 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic48 _ _ _ Shared02.fact86 («conditional_rule.product-has-isolated-point» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h148 : Nonempty (sp2) := condition39
  have _h149 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic49 _ _ _ Shared03.fact333 («conditional_rule.product-weakly-locally-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ fact61 fact59 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact64 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared03.fact311 Shared02.fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared03.fact323 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic78 _ _ _ _ _ fact58 fact64 fact65 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h163 : Nonempty (sp2) := condition39
  have _h164 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic105 _ _ _ Shared02.fact96 («conditional_rule.product-rigid-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h167 : Nonempty (sp2) := condition39
  have _h168 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic234 _ _ _ _ _ Shared02.fact60 Shared02.fact89 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h171 : Nonempty (sp2) := condition39
  have _h172 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic116 _ _ _ Shared03.fact328 Shared02.fact99 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h175 : Nonempty (sp2) := condition39
  have _h176 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared03.fact259 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h179 : Nonempty (sp2) := condition39
  have _h180 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared03.fact275 («conditional_rule.product-finite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h183 : Nonempty (sp2) := condition39
  have _h184 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared03.fact254 («conditional_rule.product-countable-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h187 : Nonempty (sp2) := condition39
  have _h188 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared03.fact332 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact233 Shared02.fact66 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared03.fact314 Shared02.fact98 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic113 _ _ _ Shared02.fact219 Shared01.fact271 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h199 : Nonempty (ℕ → unitInterval) := condition0
  have _h200 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic76 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact291 Shared03.fact319 Shared03.fact280 Shared01.fact288 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic119 _ _ _ Shared03.fact333 Shared03.fact296 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic78 _ _ _ _ _ Shared03.fact316 Shared03.fact311 Shared03.fact323 Shared03.fact283 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact84 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h211 : Nonempty (ℕ → unitInterval) := condition0
  have _h212 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic145 _ _ _ _ _ Shared02.fact171 Shared02.fact195 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty (sp3) := by
  have h216 : Nonempty (ℕ → unitInterval) := condition0
  let : Nonempty (ℕ → unitInterval) := h216
  have h215 : Nonempty (sp3) := inferInstance
  exact h215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty Bool := by
  have h219 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h219
  have h218 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h219
    exact (inferInstance))
  exact h218
private theorem fact87 : ¬(PreconnectedSpace (sp1)) :=
  have _h217 : Nonempty (sp3) := condition85
  have _h220 : Nonempty Bool := condition86
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h223 : Nonempty (sp3) := condition85
  have _h224 : Nonempty Bool := condition86
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact89 : LocallyConnectedSpace (sp1) :=
  propLogic46 _ _ _ fact4 Shared03.fact91 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact91 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic49 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic49 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact94 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic49 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact95 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic49 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact96 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic49 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic49 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact98 : ¬(DiscreteTopology (sp1)) :=
  propLogic49 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic49 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact100 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact102 : ¬(CompactSpace (sp1)) :=
  propLogic49 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact103 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic49 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact104 : SigmaCompactSpace (sp1) :=
  propLogic46 _ _ _ fact19 Shared03.fact100 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact93 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact106 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic89 _ _ _ Shared03.fact87 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h263 : Nonempty (sp3) := condition85
  have _h264 : Nonempty Bool := condition86
  propLogic183 _ _ _ _ _ fact9 Shared03.fact94 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic188 _ _ _ _ _ _ _ _ _ _ fact36 Shared03.fact99 fact21 Shared03.fact70 fact26 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic105 _ _ _ Shared03.fact97 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact112 : SecondCountableTopology (sp1) :=
  propLogic46 _ _ _ fact24 Shared03.fact98 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic49 _ _ _ fact29 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h279 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h274 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact112 fact113 h279
  exact h274
private theorem fact115 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic49 _ _ _ fact31 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic49 _ _ _ fact32 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact117 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic49 _ _ _ fact33 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic49 _ _ _ fact34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic46 _ _ _ fact35 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact120 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic46 _ _ _ fact36 Shared03.fact99 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty ℕ := by
  have h294 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h294
  have h293 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h294
    exact (inferInstance))
  exact h293
private theorem fact122 : ¬(PreconnectedSpace (sp5)) :=
  have _h295 : Nonempty ℕ := condition121
  have _h296 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic43 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h299 : Nonempty ℕ := condition121
  have _h300 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic43 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : LocallyConnectedSpace (sp5) :=
  propLogic21 _ _ _ Shared03.fact198 Shared03.fact287 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact11 Shared01.fact271 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact126 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp5)))
private theorem fact127 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h309 : Nonempty ℕ := condition121
  have _h310 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic44 _ _ _ Shared03.fact273 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(TotallyDisconnectedSpace (sp5)) :=
  have _h313 : Nonempty ℕ := condition121
  have _h314 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic44 _ _ _ Shared01.fact288 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact129 : ¬(TotallySeparatedSpace (sp5)) :=
  have _h317 : Nonempty ℕ := condition121
  have _h318 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic44 _ _ _ Shared01.fact289 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h321 : Nonempty ℕ := condition121
  have _h322 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic44 _ _ _ Shared01.fact291 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h325 : Nonempty ℕ := condition121
  have _h326 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic44 _ _ _ Shared01.fact285 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact132 : ¬(DiscreteTopology (sp5)) :=
  have _h329 : Nonempty ℕ := condition121
  propLogic80 _ _ Shared03.fact272 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  have _h332 : Nonempty ℕ := condition121
  have _h333 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic77 _ _ _ Shared01.fact283 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact134 : SigmaCompactSpace (sp5) :=
  propLogic21 _ _ _ Shared03.fact219 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact135 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared03.fact307 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : RegularSpace (sp5) :=
  propLogic21 _ _ _ Shared02.fact159 fact135 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : T1Space (sp5) :=
  propLogic21 _ _ _ Shared03.fact183 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  have _h345 : Nonempty ℕ := condition121
  have _h346 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic77 _ _ _ Shared01.fact262 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic32 _ _ _ _ _ fact134 fact136 fact137 fact138 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp5)))
private theorem fact140 : ¬(ContractibleSpace (sp5)) :=
  propLogic43 _ _ _ Shared02.fact147 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(CompactSpace (sp5)) :=
  have _h354 : Nonempty ℕ := condition121
  have _h355 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic43 _ _ _ Shared03.fact148 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(LocallyCompactSpace (sp5)) :=
  have _h358 : Nonempty ℕ := condition121
  have _h359 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic77 _ _ _ Shared03.fact282 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic40 _ _ _ Shared03.fact210 Shared03.fact295 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic44 _ _ _ Shared01.fact272 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h366 : Nonempty ℕ := condition121
  have _h367 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic186 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact191 Shared03.fact244 Shared01.fact273 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact148 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h372 : Nonempty ℕ := condition121
  have _h373 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic184 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact191 Shared03.fact217 Shared03.fact244 Shared03.fact310 Shared01.fact273 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact150 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h378 : Nonempty ℕ := condition121
  have _h379 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic81 _ _ _ Shared02.fact160 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact151 : SecondCountableTopology (sp5) :=
  propLogic21 _ _ _ Shared03.fact179 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  have _h385 : Nonempty ℕ := condition121
  have _h386 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic77 _ _ _ Shared01.fact264 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h388 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h381 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact151 fact152 h388
  exact h381
private theorem fact154 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic209 _ _ _ _ _ _ _ _ Shared03.fact146 Shared01.fact265 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact155 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic21 _ _ _ Shared03.fact170 Shared01.fact261 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : CompletelyNormalSpace (sp5) :=
  have _h395 : Nonempty ℕ := condition121
  propLogic110 _ _ _ Shared03.fact146 Shared01.fact257 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic16 _ _ _ _ fact151 fact156 fact155 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp5)))
private theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic21 _ _ _ Shared03.fact153 Shared03.fact232 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic21 _ _ _ Shared03.fact217 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ Shared03.fact270 Shared03.fact272 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared01.fact267 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ Shared01.fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h411 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h410 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic252 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared03.fact244 Shared03.fact309 Shared01.fact264 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty Circle := by
  have h414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h415 : Nonempty Circle := condition165
  let : Nonempty Circle := h415
  have h413 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty ℝ := by
  have h417 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h417
private theorem fact168 : ¬(PreconnectedSpace (sp7)) :=
  have _h416 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition166
  have _h418 : Nonempty ℝ := condition167
  propLogic115 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h421 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition166
  have _h422 : Nonempty ℝ := condition167
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact170 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic49 _ _ _ Shared00.fact348 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact171 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact172 : T1Space (sp7) :=
  propLogic46 _ _ _ Shared00.fact359 Shared03.fact407 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact174 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic19 _ _ _ fact172 fact173 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact175 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact176 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact178 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact179 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact180 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact181 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic46 _ _ _ Shared00.fact335 Shared03.fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact182 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact183 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact184 : ¬(CompactSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact367 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact185 : LocallyCompactSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact345 Shared03.fact425 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact186 : SigmaCompactSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact356 Shared03.fact431 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic48 _ _ _ Shared03.fact398 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact188 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic50 _ _ _ Shared00.fact342 Shared03.fact391 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h463 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition166
  have _h464 : Nonempty ℝ := condition167
  propLogic147 _ _ _ Shared00.fact348 Shared03.fact396 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact190 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact191 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic1 _ _ _ Shared00.fact315 Shared03.fact424 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact192 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact428 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact194 : SecondCountableTopology (sp7) :=
  propLogic46 _ _ _ Shared00.fact353 Shared03.fact402 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact195 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic49 _ _ _ Shared00.fact330 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h479 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h474 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic27 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact194 fact195 h479
  exact h474
private theorem fact197 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact327 Shared03.fact375 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact198 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact332 Shared03.fact378 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact199 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact325 Shared03.fact373 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact200 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact374 Shared03.fact416 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact201 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact306 Shared03.fact369 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact202 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic46 _ _ _ Shared00.fact354 Shared03.fact403 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact203 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic96 _ _ _ Shared03.fact406 Shared03.fact400 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact204 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact205 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty (ℕ → Bool) := by
  have h498 : Nonempty (ℕ → Bool) := inferInstance
  exact h498
private theorem fact207 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h497 : Nonempty ℝ := condition167
  have _h499 : Nonempty (ℕ → Bool) := condition206
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact208 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h502 : Nonempty ℝ := condition167
  have _h503 : Nonempty (ℕ → Bool) := condition206
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact209 : ¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic44 _ _ _ Shared03.fact201 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact211 : T1Space ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact407 Shared03.fact161 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact213 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic19 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact214 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact215 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact216 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic44 _ _ _ Shared03.fact214 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact218 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic44 _ _ _ Shared03.fact163 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact219 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact220 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact380 Shared03.fact187 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact221 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact222 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact223 : ¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ Shared03.fact367 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact224 : LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact425 Shared03.fact197 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact225 : SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact431 Shared03.fact205 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic44 _ _ _ Shared03.fact207 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact227 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared03.fact391 Shared03.fact164 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact228 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h544 : Nonempty ℝ := condition167
  have _h545 : Nonempty (ℕ → Bool) := condition206
  propLogic230 _ _ _ Shared03.fact396 Shared03.fact201 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact229 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact230 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic21 _ _ _ Shared03.fact424 Shared03.fact165 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact232 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic77 _ _ _ Shared03.fact212 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact233 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h556 : Nonempty (ℕ → Bool) := condition206
  propLogic164 _ _ _ _ _ Shared03.fact386 Shared03.fact384 Shared03.fact158 Shared03.fact367 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact234 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact372 Shared03.fact167 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact235 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact375 Shared03.fact440 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact236 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact378 Shared03.fact445 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact237 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact373 Shared03.fact168 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact416 Shared03.fact462 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact369 Shared03.fact152 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact240 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic38 _ _ _ Shared03.fact403 Shared03.fact216 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty TopologyByExample.MetricFan := by
  have h574 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h574
private theorem fact242 : ¬(PreconnectedSpace (sp6)) :=
  have _h573 : Nonempty ℝ := condition167
  have _h575 : Nonempty TopologyByExample.MetricFan := condition241
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact243 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h578 : Nonempty ℝ := condition167
  have _h579 : Nonempty TopologyByExample.MetricFan := condition241
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic44 _ _ _ Shared00.fact127 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact242 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact246 : T1Space (sp6) :=
  propLogic38 _ _ _ Shared03.fact407 Shared01.fact246 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact248 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic19 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact249 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact253 : ¬(DiscreteTopology (sp6)) :=
  propLogic44 _ _ _ Shared00.fact116 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic38 _ _ _ Shared03.fact380 Shared00.fact124 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact257 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact258 : ¬(CompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact207 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact259 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact226 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact260 : SigmaCompactSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact431 Shared01.fact219 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact261 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic44 _ _ _ Shared01.fact240 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact262 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic107 _ _ _ Shared00.fact125 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact263 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h620 : Nonempty ℝ := condition167
  have _h621 : Nonempty TopologyByExample.MetricFan := condition241
  propLogic230 _ _ _ Shared03.fact396 Shared00.fact127 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact264 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact265 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact402 Shared01.fact222 Shared01.fact211 Shared00.fact116 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact267 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic77 _ _ _ Shared00.fact133 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h632 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))
    have h631 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic228 (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 Shared00.fact126 Shared03.fact367 Shared01.fact207 h632
    exact h631
private theorem fact269 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic38 _ _ _ Shared03.fact372 Shared00.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact270 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact375 Shared00.fact115 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact271 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact378 Shared00.fact122 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact373 Shared01.fact230 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact273 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact416 Shared00.fact140 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact274 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact369 Shared01.fact213 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact403 Shared01.fact244 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h648 : Nonempty ℝ := condition167
  have _h649 : Nonempty ℕ := condition121
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact277 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h652 : Nonempty ℝ := condition167
  have _h653 : Nonempty ℕ := condition121
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact278 : LocallyConnectedSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact396 Shared03.fact198 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact276 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact280 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact407 Shared03.fact183 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ))) :=
  propLogic19 _ _ _ fact280 fact281 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact283 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact284 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact285 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact286 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ)))
private theorem fact287 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact288 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ)))
private theorem fact289 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact380 Shared03.fact449 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ)))
private theorem fact290 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact291 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact292 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact148 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact293 : LocallyCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact425 Shared03.fact199 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact294 : SigmaCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact431 Shared03.fact219 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic44 _ _ _ Shared03.fact210 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact296 : TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ)) :=
  propLogic107 _ _ _ Shared03.fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact297 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h694 : Nonempty ℝ := condition167
  have _h695 : Nonempty ℕ := condition121
  propLogic168 _ _ _ _ _ Shared03.fact409 Shared03.fact191 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact298 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact299 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic21 _ _ _ Shared03.fact424 Shared03.fact437 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact301 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic77 _ _ _ Shared02.fact160 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h706 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder)))
    have h705 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := propLogic228 (CompactSpace ℕ) (CompactSpace ℝ) (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 Shared03.fact463 Shared03.fact367 Shared03.fact148 h706
    exact h705
private theorem fact303 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact372 Shared03.fact169 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ)))
private theorem fact304 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact375 Shared03.fact441 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ)))
private theorem fact305 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact378 Shared03.fact446 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact306 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact373 Shared03.fact170 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact307 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact416 Shared03.fact465 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact369 Shared03.fact153 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact309 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic38 _ _ _ Shared03.fact403 Shared03.fact217 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h724 : Nonempty (ℕ → Bool) := condition206
  let : Nonempty (ℕ → Bool) := h724
  have h725 : Nonempty ℕ := condition121
  let : Nonempty ℕ := h725
  have h723 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h723
private theorem fact311 : ¬(PreconnectedSpace (sp9)) :=
  have _h722 : Nonempty ℝ := condition167
  have _h726 : Nonempty ((ℕ → Bool) × (ℕ)) := condition310
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact312 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h729 : Nonempty ℝ := condition167
  have _h730 : Nonempty ((ℕ → Bool) × (ℕ)) := condition310
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact313 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic151 _ _ _ Shared03.fact202 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact314 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact315 : T1Space (sp9) :=
  propLogic150 _ _ _ Shared03.fact407 Shared03.fact184 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact317 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic19 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact318 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact319 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic151 _ _ _ Shared03.fact215 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact322 : ¬(DiscreteTopology (sp9)) :=
  propLogic151 _ _ _ Shared03.fact178 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact323 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact324 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic150 _ _ _ Shared03.fact380 Shared03.fact192 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact325 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact326 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact327 : ¬(CompactSpace (sp9)) :=
  propLogic151 _ _ _ Shared03.fact151 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact328 : LocallyCompactSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact425 Shared03.fact200 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact329 : SigmaCompactSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact431 Shared03.fact220 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact330 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic151 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint (sp9)) :=
  propLogic200 _ _ _ Shared03.fact391 Shared03.fact193 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h771 : Nonempty ℝ := condition167
  have _h772 : Nonempty ((ℕ → Bool) × (ℕ)) := condition310
  propLogic230 _ _ _ Shared03.fact396 Shared03.fact202 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact334 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic20 _ _ _ Shared03.fact424 Shared03.fact166 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact336 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic163 _ _ _ Shared03.fact213 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h783 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)))
    have h782 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic253 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 Shared03.fact194 Shared03.fact367 Shared03.fact151 h783
    exact h782
private theorem fact338 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic150 _ _ _ Shared03.fact372 Shared03.fact185 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact339 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact375 Shared03.fact177 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact340 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact378 Shared03.fact186 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact341 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact373 Shared03.fact171 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact342 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact416 Shared03.fact226 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact369 Shared03.fact154 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact344 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact403 Shared03.fact218 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h801 : Nonempty (ℕ → Bool) := condition206
  let : Nonempty (ℕ → Bool) := h801
  have h800 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h800
private theorem fact346 : ¬(PreconnectedSpace (sp10)) :=
  have _h799 : Nonempty ℝ := condition167
  have _h802 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition345
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact347 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h805 : Nonempty ℝ := condition167
  have _h806 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition345
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact348 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic151 _ _ _ Shared03.fact457 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact350 : T1Space (sp10) :=
  propLogic150 _ _ _ Shared03.fact407 Shared03.fact454 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact352 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic19 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp10)))
private theorem fact353 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact354 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact357 : ¬(DiscreteTopology (sp10)) :=
  propLogic149 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact359 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic150 _ _ _ Shared03.fact380 Shared03.fact450 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact360 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact361 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact362 : ¬(CompactSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact367 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact363 : LocallyCompactSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact425 Shared03.fact456 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact364 : SigmaCompactSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact431 Shared03.fact460 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact365 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic149 _ _ _ Shared03.fact398 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact366 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic152 _ _ _ Shared03.fact451 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact367 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h847 : Nonempty ℝ := condition167
  have _h848 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition345
  propLogic230 _ _ _ Shared03.fact396 Shared03.fact457 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact368 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact369 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic20 _ _ _ Shared03.fact424 Shared03.fact438 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact370 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact371 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic154 _ _ _ Shared03.fact428 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h859 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h858 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := propLogic253 (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 Shared03.fact455 Shared03.fact367 Shared03.fact432 h859
    exact h858
private theorem fact373 : TopologyByExample.EmbeddableInRealLine (sp10) :=
  propLogic150 _ _ _ Shared03.fact372 Shared03.fact444 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact374 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact375 Shared03.fact442 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact375 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact378 Shared03.fact447 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact376 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact373 Shared03.fact439 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact377 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact416 Shared03.fact466 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact369 Shared03.fact433 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact379 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic150 _ _ _ Shared03.fact403 Shared03.fact459 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h877 : Nonempty ℕ := condition121
  let : Nonempty ℕ := h877
  have h876 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h876
private theorem fact381 : ¬(PreconnectedSpace (sp8)) :=
  have _h875 : Nonempty ℝ := condition167
  have _h878 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition380
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact382 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h881 : Nonempty ℝ := condition167
  have _h882 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition380
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact383 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic151 _ _ _ Shared01.fact407 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact384 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact385 : T1Space (sp8) :=
  propLogic150 _ _ _ Shared03.fact407 Shared01.fact402 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact386 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact387 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic19 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact388 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact389 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact392 : ¬(DiscreteTopology (sp8)) :=
  propLogic149 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact393 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact394 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic150 _ _ _ Shared03.fact380 Shared01.fact396 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact395 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact396 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact397 : ¬(CompactSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact367 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact398 : LocallyCompactSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact425 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact399 : SigmaCompactSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact431 Shared01.fact417 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact400 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact398 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact401 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic152 _ _ _ Shared01.fact399 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact402 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h923 : Nonempty ℝ := condition167
  have _h924 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition380
  propLogic230 _ _ _ Shared03.fact396 Shared01.fact407 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact403 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact404 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact402 Shared01.fact401 Shared01.fact414 Shared01.fact393 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact405 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact406 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic154 _ _ _ Shared03.fact428 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h935 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)))
    have h934 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic253 (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 Shared01.fact403 Shared03.fact367 Shared01.fact388 h935
    exact h934
private theorem fact408 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic150 _ _ _ Shared03.fact372 Shared01.fact394 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact409 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact375 Shared01.fact392 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact410 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact378 Shared01.fact395 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact411 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact373 Shared01.fact391 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact412 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact416 Shared01.fact422 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact413 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact369 Shared01.fact390 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact414 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact403 Shared01.fact415 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition415 : Nonempty (ℕ → ℕ) := by
  have h953 : Nonempty (ℕ → ℕ) := inferInstance
  exact h953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition416 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := by
  have h954 : Nonempty (ℕ → ℕ) := condition415
  let : Nonempty (ℕ → ℕ) := h954
  have h952 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := inferInstance
  exact h952
private theorem fact417 : ¬(PreconnectedSpace (sp4)) :=
  have _h951 : Nonempty ℝ := condition167
  have _h955 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition416
  propLogic115 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact418 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h958 : Nonempty ℝ := condition167
  have _h959 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition416
  propLogic115 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact419 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared02.fact49 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact420 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic151 _ _ _ fact419 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact421 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact422 : T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact34 Shared01.fact246 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact423 : T1Space (sp4) :=
  propLogic150 _ _ _ Shared03.fact407 fact422 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact424 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact425 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic19 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact426 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact409 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact427 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact428 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact419 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact429 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact429 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact430 : ¬(DiscreteTopology (sp4)) :=
  propLogic149 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact431 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact432 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact44 Shared00.fact124 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic150 _ _ _ Shared03.fact380 fact432 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact434 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact418 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact435 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact436 : ¬(CompactSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact367 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact437 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic151 _ _ _ fact437 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact439 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared02.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact440 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic151 _ _ _ fact439 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact441 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic149 _ _ _ Shared03.fact398 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact442 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic107 _ _ _ Shared00.fact125 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic152 _ _ _ fact442 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact444 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h1012 : Nonempty ℝ := condition167
  have _h1013 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition416
  propLogic230 _ _ _ Shared03.fact396 fact419 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact445 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact446 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact28 Shared01.fact222 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact447 : SecondCountableTopology (sp4) :=
  propLogic150 _ _ _ Shared03.fact402 fact446 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact448 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic36 _ _ Shared01.fact210 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact449 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic44 _ _ _ fact448 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact450 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic151 _ _ _ fact449 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact451 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic96 _ _ _ fact447 fact450 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact452 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact453 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic154 _ _ _ Shared03.fact428 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1035 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)))
    have h1034 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := propLogic228 (CompactSpace TopologyByExample.MetricFan) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared02.fact46 Shared00.fact126 Shared02.fact3 Shared01.fact207 h1035
    exact h1034
private theorem fact455 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1038 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)))
    have h1033 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic253 (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact393 fact454 Shared03.fact367 fact455 h1038
    exact h1033
private theorem fact457 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact35 Shared00.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact458 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic150 _ _ _ Shared03.fact372 fact457 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact459 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact30 Shared00.fact115 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact460 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact375 fact459 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact461 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact36 Shared00.fact122 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact462 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact378 fact461 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact463 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact25 Shared01.fact230 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact464 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact373 fact463 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact465 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact58 Shared00.fact140 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact466 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact416 fact465 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact467 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact6 Shared01.fact213 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact468 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact369 fact467 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact469 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic38 _ _ _ Shared02.fact19 Shared01.fact244 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact470 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic150 _ _ _ Shared03.fact403 fact469 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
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
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared03.fact245, Shared03.fact300, Shared03.fact288, fact77, fact78, Shared03.fact328, Shared03.fact327, Shared03.fact331, Shared03.fact337, Shared03.fact306, Shared03.fact263, Shared03.fact302, fact79, fact53, Shared03.fact277, Shared03.fact239, Shared03.fact283, Shared03.fact316, Shared03.fact296, Shared03.fact281, fact80, fact81, fact82, fact83, Shared03.fact304, fact84, Shared03.fact274, Shared03.fact259, Shared03.fact275, Shared03.fact254, Shared03.fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared03.fact245) (dec_true Shared03.fact300) (dec_true Shared03.fact288) (dec_false fact77) (dec_false fact78) (dec_false Shared03.fact328) (dec_false Shared03.fact327) (dec_false Shared03.fact331) (dec_false Shared03.fact337) (dec_false Shared03.fact306) (dec_false Shared03.fact263) (dec_false Shared03.fact302) (dec_false fact79) (dec_true fact53) (dec_false Shared03.fact277) (dec_false Shared03.fact239) (dec_false Shared03.fact283) (dec_true Shared03.fact316) (dec_false Shared03.fact296) (dec_false Shared03.fact281) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false Shared03.fact304) (dec_false fact84) (dec_false Shared03.fact274) (dec_false Shared03.fact259) (dec_false Shared03.fact275) (dec_false Shared03.fact254) (dec_false Shared03.fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared03.fact233, Shared03.fact314⟩, realises15⟩
-- 0010000000000000010100000000000: sum(sum(hilbert-cube, rational-tangent-disc), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), @OrderTopology (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)))) := ⟨fact87, fact88, fact89, fact90, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact91, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact114, fact113, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)) = (fun i ↦ (655364 : Nat).testBit i.val) :=
  Core.mk_realises 655364 (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact91) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact114) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655364 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) ⊕ (TopologyByExample.RationalTangentDisc)) ⊕ (Bool)), inferInstance, ⟨fact119, fact120⟩, realises30⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact139, fact140, fact141, fact142, fact143, fact134, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact153, fact152, fact138, fact154, fact155, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact134) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact152) (dec_false fact138) (dec_true fact154) (dec_true fact155) (dec_true fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact158, fact159⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared03.fact244, Shared03.fact243, Shared03.fact287, fact160, fact161, Shared03.fact273, Shared01.fact288, Shared01.fact289, Shared01.fact291, Shared01.fact285, Shared03.fact272, Shared01.fact283, Shared01.fact267, fact52, Shared03.fact276, Shared03.fact236, Shared03.fact282, Shared03.fact315, Shared03.fact295, Shared01.fact272, Shared01.fact273, fact162, Shared03.fact308, fact163, Shared01.fact284, fact164, Shared01.fact264, Shared01.fact262, Shared01.fact265, Shared01.fact261, Shared01.fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared03.fact244) (dec_true Shared03.fact243) (dec_true Shared03.fact287) (dec_false fact160) (dec_false fact161) (dec_false Shared03.fact273) (dec_false Shared01.fact288) (dec_false Shared01.fact289) (dec_false Shared01.fact291) (dec_false Shared01.fact285) (dec_false Shared03.fact272) (dec_false Shared01.fact283) (dec_false Shared01.fact267) (dec_true fact52) (dec_false Shared03.fact276) (dec_false Shared03.fact236) (dec_false Shared03.fact282) (dec_true Shared03.fact315) (dec_false Shared03.fact295) (dec_false Shared01.fact272) (dec_false Shared01.fact273) (dec_false fact162) (dec_false Shared03.fact308) (dec_false fact163) (dec_false Shared01.fact284) (dec_false fact164) (dec_false Shared01.fact264) (dec_false Shared01.fact262) (dec_true Shared01.fact265) (dec_true Shared01.fact261) (dec_true Shared01.fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared03.fact232, Shared03.fact309⟩, realises73⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact168, fact169, fact170, fact171, fact174, fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact196, fact195, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact174) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact196) (dec_false fact195) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact201, fact202⟩, realises143⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact386, Shared03.fact385, Shared03.fact396, fact203, fact204, Shared03.fact411, Shared03.fact409, Shared03.fact413, Shared03.fact419, Shared03.fact429, Shared03.fact390, Shared03.fact400, Shared03.fact380, fact205, Shared03.fact387, Shared03.fact367, Shared03.fact425, Shared03.fact431, Shared03.fact398, Shared03.fact391, Shared03.fact384, Shared03.fact383, Shared03.fact424, Shared03.fact382, Shared03.fact428, Shared03.fact393, Shared03.fact372, Shared03.fact375, Shared03.fact378, Shared03.fact373, Shared03.fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact386) (dec_true Shared03.fact385) (dec_true Shared03.fact396) (dec_false fact203) (dec_false fact204) (dec_false Shared03.fact411) (dec_false Shared03.fact409) (dec_false Shared03.fact413) (dec_false Shared03.fact419) (dec_false Shared03.fact429) (dec_false Shared03.fact390) (dec_false Shared03.fact400) (dec_true Shared03.fact380) (dec_true fact205) (dec_false Shared03.fact387) (dec_false Shared03.fact367) (dec_true Shared03.fact425) (dec_true Shared03.fact431) (dec_false Shared03.fact398) (dec_false Shared03.fact391) (dec_true Shared03.fact384) (dec_true Shared03.fact383) (dec_true Shared03.fact424) (dec_true Shared03.fact382) (dec_false Shared03.fact428) (dec_true Shared03.fact393) (dec_true Shared03.fact372) (dec_true Shared03.fact375) (dec_true Shared03.fact378) (dec_true Shared03.fact373) (dec_true Shared03.fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact369, Shared03.fact403⟩, realises184⟩
-- 0000000000001000110000100011111: sum(real-line, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) := ⟨fact207, fact208, fact209, fact210, fact213, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  Core.mk_realises 2084769792 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact213) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact239, fact240⟩, realises212⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact242, fact243, fact244, fact245, fact248, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact248) (dec_false fact247) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact274, fact275⟩, realises217⟩
-- 0010000000001000110100100111111: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) := ⟨fact276, fact277, fact278, fact279, fact282, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  Core.mk_realises 2118848516 (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact282) (dec_false fact281) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, ⟨fact308, fact309⟩, realises218⟩
-- 0000000000001000110000100111111: sum(real-line, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact311, fact312, fact313, fact314, fact317, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  Core.mk_realises 2118324224 (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact317) (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact343, fact344⟩, realises220⟩
-- 0000000000001000110100100111111: sum(real-line, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) := ⟨fact346, fact347, fact348, fact349, fact352, fact351, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  Core.mk_realises 2118848512 (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact352) (dec_false fact351) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact378, fact379⟩, realises221⟩
-- 0000000000001000110100000111111: sum(real-line, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(PreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact381, fact382, fact383, fact384, fact387, fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  Core.mk_realises 2114654208 (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact387) (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_true fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact413, fact414⟩, realises222⟩
-- 0000000000001000000100000111111: sum(real-line, sum(baire-space, metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(SigmaCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), @OrderTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact417, fact418, fact420, fact421, fact425, fact424, fact426, fact427, fact428, fact429, fact430, fact431, fact433, fact434, fact435, fact436, fact438, fact440, fact441, fact443, fact444, fact445, fact451, fact452, fact453, fact456, fact458, fact460, fact462, fact464, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  Core.mk_realises 2114457600 (dec_false fact417) (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact425) (dec_false fact424) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact438) (dec_false fact440) (dec_false fact441) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact456) (dec_true fact458) (dec_true fact460) (dec_true fact462) (dec_true fact464) (dec_true fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), inferInstance, ⟨fact468, fact470⟩, realises223⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
