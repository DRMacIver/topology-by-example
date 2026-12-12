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
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact4 : LocallyConnectedSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact148 Shared01.fact271 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic50 _ _ _ Shared03.fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact161 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact172 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact177 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact164 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact13 : ¬(DiscreteTopology (sp3)) :=
  propLogic50 _ _ _ Shared03.fact138 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact162 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact15 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact17 : ¬(CompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact220 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact18 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact266 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact19 : SigmaCompactSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact151 Shared01.fact299 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact152 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic63 _ _ _ Shared03.fact142 Shared01.fact330 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h48 : Nonempty (ℕ → unitInterval) := condition0
  have _h49 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic251 _ _ _ _ _ Shared03.fact145 Shared01.fact266 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact24 : SecondCountableTopology (sp3) :=
  propLogic71 _ _ _ Shared03.fact129 Shared01.fact294 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact25 : T2Space (sp3) :=
  propLogic71 _ _ _ Shared03.fact150 Shared01.fact304 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic102 _ _ _ _ _ fact19 fact24 fact25 fact18 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic65 _ _ _ Shared03.fact163 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic50 _ _ _ Shared03.fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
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
  have h63 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact24 fact29 h66
  exact h63
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact135 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact134 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact131 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ Shared03.fact130 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact116 Shared01.fact216 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact36 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic71 _ _ _ Shared03.fact166 Shared01.fact293 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact229 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact284 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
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
  propLogic77 _ _ _ Shared03.fact23 («conditional_rule.product-locally-connected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact42 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic117 _ _ _ Shared01.fact301 Shared03.fact26 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h96 : Nonempty (sp2) := condition39
  have _h97 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic77 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h100 : Nonempty (sp2) := condition39
  have _h101 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic77 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h104 : Nonempty (sp2) := condition39
  have _h105 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic77 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h108 : Nonempty (sp2) := condition39
  have _h109 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic77 _ _ _ Shared03.fact42 («conditional_rule.product-zero-dimensional» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h112 : Nonempty (sp2) := condition39
  have _h113 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic77 _ _ _ Shared03.fact38 («conditional_rule.product-scattered» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  have _h116 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic57 _ _ Shared01.fact247 («conditional_rule.product-discrete-first-factor» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h119 : Nonempty (sp2) := condition39
  have _h120 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic98 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have _h123 : Nonempty (sp2) := condition39
  have _h124 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact218 Shared01.fact306 Shared01.fact265 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : ContractibleSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
private theorem fact53 : ContractibleSpace (sp2) :=
  propLogic71 _ _ _ Shared03.fact126 fact52 («conditional_rule.product-contractible» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact54 : ContractibleSpace (sp0) :=
  propLogic76 _ _ _ fact53 Shared03.fact10 («conditional_rule.product-contractible» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact55 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic118 _ _ _ Shared01.fact261 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact56 : ¬(CompactSpace (sp0)) :=
  have _h133 : Nonempty (sp2) := condition39
  have _h134 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic78 _ _ _ Shared01.fact223 («conditional_rule.product-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact57 : ¬(LocallyCompactSpace (sp0)) :=
  have _h137 : Nonempty (sp2) := condition39
  have _h138 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ Shared01.fact267 («conditional_rule.product-locally-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact300 Shared03.fact16 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact59 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic79 _ _ _ Shared01.fact280 Shared03.fact32 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic77 _ _ _ Shared03.fact27 («conditional_rule.product-has-isolated-point» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h148 : Nonempty (sp2) := condition39
  have _h149 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic78 _ _ _ Shared01.fact317 («conditional_rule.product-weakly-locally-compact» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic120 _ _ _ fact61 fact59 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact64 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ Shared01.fact295 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact65 : T2Space (sp0) :=
  propLogic1 _ _ _ Shared01.fact307 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic102 _ _ _ _ _ fact58 fact64 fact65 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h163 : Nonempty (sp2) := condition39
  have _h164 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic98 _ _ _ Shared03.fact37 («conditional_rule.product-rigid-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h167 : Nonempty (sp2) := condition39
  have _h168 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic232 _ _ _ _ _ Shared03.fact1 Shared03.fact30 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h171 : Nonempty (sp2) := condition39
  have _h172 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic117 _ _ _ Shared01.fact312 Shared03.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h175 : Nonempty (sp2) := condition39
  have _h176 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ Shared01.fact243 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h179 : Nonempty (sp2) := condition39
  have _h180 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ Shared01.fact259 («conditional_rule.product-finite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h183 : Nonempty (sp2) := condition39
  have _h184 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ Shared01.fact238 («conditional_rule.product-countable-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h187 : Nonempty (sp2) := condition39
  have _h188 : Nonempty TopologyByExample.CombSpace := condition40
  propLogic118 _ _ _ Shared01.fact316 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact217 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact298 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp2)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic93 _ _ _ Shared03.fact167 Shared01.fact329 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h199 : Nonempty (ℕ → unitInterval) := condition0
  have _h200 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic49 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact117 Shared03.fact169 Shared03.fact142 Shared01.fact335 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic120 _ _ _ Shared01.fact317 Shared01.fact280 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp2)) (h2 := h2))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic102 _ _ _ _ _ Shared01.fact300 Shared01.fact295 Shared01.fact307 Shared01.fact267 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact84 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h211 : Nonempty (ℕ → unitInterval) := condition0
  have _h212 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic145 _ _ _ _ _ Shared03.fact119 Shared03.fact143 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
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
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h223 : Nonempty (sp3) := condition85
  have _h224 : Nonempty Bool := condition86
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact89 : LocallyConnectedSpace (sp1) :=
  propLogic76 _ _ _ fact4 Shared02.fact99 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact91 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic78 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic78 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact94 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic78 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact95 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic78 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact96 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic78 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact98 : ¬(DiscreteTopology (sp1)) :=
  propLogic78 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic78 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact100 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact102 : ¬(CompactSpace (sp1)) :=
  propLogic78 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact103 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic78 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact104 : SigmaCompactSpace (sp1) :=
  propLogic76 _ _ _ fact19 Shared02.fact108 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic77 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact106 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic116 _ _ _ Shared02.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h263 : Nonempty (sp3) := condition85
  have _h264 : Nonempty Bool := condition86
  propLogic187 _ _ _ _ _ fact9 Shared03.fact357 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic192 _ _ _ _ _ _ _ _ _ _ fact36 Shared03.fact351 fact21 Shared03.fact308 fact26 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact105 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact112 : SecondCountableTopology (sp1) :=
  propLogic76 _ _ _ fact24 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic78 _ _ _ fact29 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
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
  have h274 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact112 fact113 h279
  exact h274
private theorem fact115 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic78 _ _ _ fact31 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ fact32 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact117 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ fact33 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic78 _ _ _ fact34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic76 _ _ _ fact35 Shared03.fact309 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact120 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic76 _ _ _ fact36 Shared03.fact351 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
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
private theorem fact122 : ¬(PreconnectedSpace (sp4)) :=
  have _h295 : Nonempty ℕ := condition121
  have _h296 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic50 _ _ _ Shared01.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact123 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h299 : Nonempty ℕ := condition121
  have _h300 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic50 _ _ _ Shared01.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact124 : LocallyConnectedSpace (sp4) :=
  propLogic18 _ _ _ Shared03.fact410 Shared01.fact271 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic93 _ _ _ Shared01.fact11 Shared01.fact329 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact126 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact127 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h309 : Nonempty ℕ := condition121
  have _h310 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic52 _ _ _ Shared01.fact257 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h313 : Nonempty ℕ := condition121
  have _h314 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic52 _ _ _ Shared01.fact335 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact129 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h317 : Nonempty ℕ := condition121
  have _h318 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic52 _ _ _ Shared01.fact336 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h321 : Nonempty ℕ := condition121
  have _h322 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic52 _ _ _ Shared01.fact338 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h325 : Nonempty ℕ := condition121
  have _h326 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic52 _ _ _ Shared01.fact334 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact132 : ¬(DiscreteTopology (sp4)) :=
  have _h329 : Nonempty ℕ := condition121
  propLogic57 _ _ Shared01.fact256 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h332 : Nonempty ℕ := condition121
  have _h333 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic94 _ _ _ Shared01.fact332 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact134 : SigmaCompactSpace (sp4) :=
  propLogic18 _ _ _ Shared03.fact430 Shared01.fact299 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact135 : RegularSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ Shared01.fact291 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact136 : RegularSpace (sp4) :=
  propLogic18 _ _ _ Shared01.fact177 fact135 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact137 : T1Space (sp4) :=
  propLogic18 _ _ _ Shared03.fact405 Shared01.fact305 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact138 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h345 : Nonempty ℕ := condition121
  have _h346 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic94 _ _ _ Shared01.fact325 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic101 _ _ _ _ _ fact134 fact136 fact137 fact138 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact140 : ¬(ContractibleSpace (sp4)) :=
  propLogic50 _ _ _ Shared01.fact164 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact141 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic65 _ _ _ Shared01.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact142 : ¬(CompactSpace (sp4)) :=
  have _h354 : Nonempty ℕ := condition121
  have _h355 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic50 _ _ _ Shared03.fact364 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact143 : ¬(LocallyCompactSpace (sp4)) :=
  have _h358 : Nonempty ℕ := condition121
  have _h359 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic94 _ _ _ Shared01.fact266 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact417 Shared01.fact279 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact145 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic52 _ _ _ Shared01.fact330 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h366 : Nonempty ℕ := condition121
  have _h367 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic190 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact422 Shared01.fact228 fact146 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h372 : Nonempty ℕ := condition121
  have _h373 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact422 Shared03.fact426 Shared01.fact228 Shared01.fact294 fact146 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h378 : Nonempty ℕ := condition121
  have _h379 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic65 _ _ _ Shared01.fact178 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact152 : SecondCountableTopology (sp4) :=
  propLogic18 _ _ _ Shared03.fact403 Shared01.fact294 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h385 : Nonempty ℕ := condition121
  have _h386 : Nonempty TopologyByExample.RationalTangentDisc := condition1
  propLogic94 _ _ _ Shared01.fact326 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h388 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h381 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact152 fact153 h388
  exact h381
private theorem fact155 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic208 _ _ _ _ _ _ _ _ Shared03.fact362 Shared01.fact327 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact156 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic18 _ _ _ Shared03.fact381 Shared01.fact324 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact157 : CompletelyNormalSpace (sp4) :=
  have _h395 : Nonempty ℕ := condition121
  propLogic53 _ _ _ Shared03.fact362 Shared01.fact323 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact158 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact152 fact157 fact156 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic18 _ _ _ Shared03.fact378 Shared01.fact216 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic18 _ _ _ Shared03.fact426 Shared01.fact293 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic19 _ _ _ Shared01.fact254 Shared01.fact256 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact162 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ Shared01.fact328 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h411 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.RationalTangentDisc := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc := h3
    first
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.connected-linearly-orderable-separable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h410 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic253 (PreconnectedSpace TopologyByExample.RationalTangentDisc) (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc) Shared01.fact228 Shared01.fact293 Shared01.fact326 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty Circle := by
  have h414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h415 : Nonempty Circle := condition166
  let : Nonempty Circle := h415
  have h413 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty ℝ := by
  have h417 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h417
private theorem fact169 : ¬(PreconnectedSpace (sp6)) :=
  have _h416 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition167
  have _h418 : Nonempty ℝ := condition168
  propLogic105 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact170 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h421 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition167
  have _h422 : Nonempty ℝ := condition168
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact171 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic78 _ _ _ Shared00.fact463 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact172 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact173 : T1Space (sp6) :=
  propLogic76 _ _ _ Shared00.fact469 Shared03.fact257 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact174 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact175 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic31 _ _ _ fact173 fact174 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact176 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact177 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact179 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact180 : ¬(DiscreteTopology (sp6)) :=
  propLogic77 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact181 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact182 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic76 _ _ _ Shared00.fact459 Shared03.fact246 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact183 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact184 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact169 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact185 : ¬(CompactSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact186 : LocallyCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact462 Shared03.fact206 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact187 : SigmaCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact468 Shared03.fact225 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact188 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact189 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic79 _ _ _ Shared00.fact460 Shared03.fact204 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h463 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition167
  have _h464 : Nonempty ℝ := condition168
  propLogic147 _ _ _ Shared00.fact463 Shared03.fact209 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact191 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact192 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic1 _ _ _ Shared00.fact451 Shared03.fact268 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact194 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact215 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact195 : SecondCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared00.fact466 Shared03.fact220 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact196 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic78 _ _ _ Shared00.fact456 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h479 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h474 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact195 fact196 h479
  exact h474
private theorem fact198 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact454 Shared03.fact241 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact199 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact458 Shared03.fact244 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact200 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact452 Shared03.fact189 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact201 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact474 Shared03.fact263 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact202 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact450 Shared03.fact181 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact203 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic76 _ _ _ Shared00.fact467 Shared03.fact222 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact204 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic68 _ _ _ Shared03.fact256 Shared03.fact213 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact205 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact206 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty (ℕ → Bool) := by
  have h498 : Nonempty (ℕ → Bool) := inferInstance
  exact h498
private theorem fact208 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h497 : Nonempty ℝ := condition168
  have _h499 : Nonempty (ℕ → Bool) := condition207
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact209 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h502 : Nonempty ℝ := condition168
  have _h503 : Nonempty (ℕ → Bool) := condition207
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact470 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact211 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact212 : T1Space ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact257 Shared03.fact454 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact214 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic31 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact215 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact216 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact473 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact219 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact321 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact220 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact221 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact246 Shared02.fact323 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact222 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact223 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact224 : ¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact225 : LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact206 Shared03.fact334 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact226 : SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact225 Shared03.fact341 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact227 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic52 _ _ _ Shared03.fact343 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact228 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic63 _ _ _ Shared03.fact204 Shared03.fact322 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact229 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  have _h544 : Nonempty ℝ := condition168
  have _h545 : Nonempty (ℕ → Bool) := condition207
  propLogic228 _ _ _ Shared03.fact209 Shared03.fact470 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact230 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact231 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic18 _ _ _ Shared03.fact268 Shared03.fact456 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ → Bool))))
private theorem fact233 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool))) :=
  propLogic94 _ _ _ Shared02.fact225 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact234 : ¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h556 : Nonempty (ℕ → Bool) := condition207
  propLogic165 _ _ _ _ _ Shared03.fact193 Shared03.fact203 Shared03.fact449 Shared03.fact178 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact235 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact188 Shared03.fact458 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact236 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact241 Shared03.fact464 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact237 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact244 Shared03.fact465 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact238 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact189 Shared03.fact459 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact239 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact263 Shared03.fact482 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact240 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact181 Shared03.fact310 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ → Bool)))
private theorem fact241 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact222 Shared03.fact352 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition242 : Nonempty TopologyByExample.MetricFan := by
  have h574 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h574
private theorem fact243 : ¬(PreconnectedSpace (sp5)) :=
  have _h573 : Nonempty ℝ := condition168
  have _h575 : Nonempty TopologyByExample.MetricFan := condition242
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h578 : Nonempty ℝ := condition168
  have _h579 : Nonempty TopologyByExample.MetricFan := condition242
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic52 _ _ _ Shared00.fact110 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact246 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact247 : T1Space (sp5) :=
  propLogic71 _ _ _ Shared03.fact257 Shared02.fact233 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact249 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic31 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact250 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact251 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact254 : ¬(DiscreteTopology (sp5)) :=
  propLogic52 _ _ _ Shared00.fact99 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact255 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact256 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic71 _ _ _ Shared03.fact246 Shared00.fact107 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact257 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact258 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact259 : ¬(CompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact173 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact260 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact198 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact261 : SigmaCompactSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact225 Shared02.fact189 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact262 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact223 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact263 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic82 _ _ _ Shared00.fact108 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact264 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h620 : Nonempty ℝ := condition168
  have _h621 : Nonempty TopologyByExample.MetricFan := condition242
  propLogic228 _ _ _ Shared03.fact209 Shared00.fact110 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact220 Shared02.fact193 Shared02.fact179 Shared00.fact99 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic94 _ _ _ Shared00.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h632 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h631 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic226 (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact249 Shared00.fact109 Shared03.fact178 Shared02.fact173 h632
    exact h631
private theorem fact270 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic71 _ _ _ Shared03.fact188 Shared00.fact104 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact271 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact241 Shared00.fact98 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact244 Shared00.fact105 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact273 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact189 Shared02.fact204 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact274 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact263 Shared00.fact123 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact181 Shared02.fact181 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic71 _ _ _ Shared03.fact222 Shared02.fact230 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact277 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h648 : Nonempty ℝ := condition168
  have _h649 : Nonempty ℕ := condition121
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h652 : Nonempty ℝ := condition168
  have _h653 : Nonempty ℕ := condition121
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact279 : LocallyConnectedSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact209 Shared03.fact410 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact280 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact281 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact257 Shared03.fact405 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact282 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact283 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ))) :=
  propLogic31 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact284 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact285 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact286 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ)))
private theorem fact288 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact289 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic50 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ)))
private theorem fact290 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact246 Shared03.fact393 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ)))
private theorem fact291 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact292 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact293 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared03.fact364 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact294 : LocallyCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact206 Shared03.fact411 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact295 : SigmaCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact225 Shared03.fact430 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared03.fact417 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact297 : TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ)) :=
  propLogic82 _ _ _ Shared03.fact398 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h694 : Nonempty ℝ := condition168
  have _h695 : Nonempty ℕ := condition121
  propLogic168 _ _ _ _ _ Shared03.fact227 Shared03.fact422 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact300 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic18 _ _ _ Shared03.fact268 Shared02.fact309 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact302 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic94 _ _ _ Shared01.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h706 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder)))
    have h705 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := propLogic226 (CompactSpace ℕ) (CompactSpace ℝ) (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact249 Shared03.fact442 Shared03.fact178 Shared03.fact364 h706
    exact h705
private theorem fact304 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact188 Shared03.fact380 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ)))
private theorem fact305 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact241 Shared03.fact384 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ)))
private theorem fact306 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact244 Shared03.fact390 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact307 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact189 Shared03.fact381 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact308 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact263 Shared03.fact444 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact181 Shared03.fact378 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact310 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic71 _ _ _ Shared03.fact222 Shared03.fact426 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h724 : Nonempty (ℕ → Bool) := condition207
  let : Nonempty (ℕ → Bool) := h724
  have h725 : Nonempty ℕ := condition121
  let : Nonempty ℕ := h725
  have h723 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h723
private theorem fact312 : ¬(PreconnectedSpace (sp8)) :=
  have _h722 : Nonempty ℝ := condition168
  have _h726 : Nonempty ((ℕ → Bool) × (ℕ)) := condition311
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact313 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h729 : Nonempty ℝ := condition168
  have _h730 : Nonempty ((ℕ → Bool) × (ℕ)) := condition311
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact314 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic151 _ _ _ Shared00.fact319 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact315 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact316 : T1Space (sp8) :=
  propLogic150 _ _ _ Shared03.fact257 Shared00.fact305 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact317 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact318 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic31 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact319 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact320 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact322 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic151 _ _ _ Shared00.fact329 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact323 : ¬(DiscreteTopology (sp8)) :=
  propLogic151 _ _ _ Shared00.fact303 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact324 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic149 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact325 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic150 _ _ _ Shared03.fact246 Shared00.fact311 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact326 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic7 _ _ fact312 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact328 : ¬(CompactSpace (sp8)) :=
  propLogic151 _ _ _ Shared01.fact453 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact329 : LocallyCompactSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact206 Shared01.fact463 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact330 : SigmaCompactSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact225 Shared01.fact470 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic151 _ _ _ Shared00.fact325 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact332 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic199 _ _ _ Shared03.fact204 Shared01.fact457 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h771 : Nonempty ℝ := condition168
  have _h772 : Nonempty ((ℕ → Bool) × (ℕ)) := condition311
  propLogic228 _ _ _ Shared03.fact209 Shared00.fact319 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact335 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact268 Shared00.fact297 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact337 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic164 _ _ _ Shared00.fact327 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h783 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)))
    have h782 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic254 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact249 Shared00.fact313 Shared03.fact178 Shared01.fact453 h783
    exact h782
private theorem fact339 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic150 _ _ _ Shared03.fact188 Shared00.fact306 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact340 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact241 Shared00.fact302 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact341 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact244 Shared00.fact307 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact342 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact189 Shared00.fact298 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact343 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact263 Shared00.fact343 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact344 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact181 Shared01.fact455 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact345 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic150 _ _ _ Shared03.fact222 Shared01.fact468 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h801 : Nonempty (ℕ → Bool) := condition207
  let : Nonempty (ℕ → Bool) := h801
  have h800 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h800
private theorem fact347 : ¬(PreconnectedSpace (sp9)) :=
  have _h799 : Nonempty ℝ := condition168
  have _h802 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition346
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h805 : Nonempty ℝ := condition168
  have _h806 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition346
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact349 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic151 _ _ _ Shared02.fact346 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact350 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact351 : T1Space (sp9) :=
  propLogic150 _ _ _ Shared03.fact257 Shared02.fact338 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact352 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact353 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic31 _ _ _ fact351 fact352 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact354 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact355 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact358 : ¬(DiscreteTopology (sp9)) :=
  propLogic149 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact359 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact360 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic150 _ _ _ Shared03.fact246 Shared02.fact326 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact361 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact348 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact362 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic7 _ _ fact347 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact363 : ¬(CompactSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact364 : LocallyCompactSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact206 Shared02.fact345 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact365 : SigmaCompactSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact225 Shared02.fact351 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact366 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic149 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact367 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic152 _ _ _ Shared02.fact330 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact368 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h847 : Nonempty ℝ := condition168
  have _h848 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition346
  propLogic228 _ _ _ Shared03.fact209 Shared02.fact346 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact369 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact370 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact268 Shared02.fact310 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact371 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact372 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic154 _ _ _ Shared03.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h859 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)))
    have h858 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic254 (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact249 Shared02.fact339 Shared03.fact178 Shared02.fact300 h859
    exact h858
private theorem fact374 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic150 _ _ _ Shared03.fact188 Shared02.fact318 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact375 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact241 Shared02.fact316 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact376 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact244 Shared02.fact321 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact377 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact189 Shared02.fact313 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact378 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact263 Shared02.fact362 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact379 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact181 Shared02.fact302 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact380 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic150 _ _ _ Shared03.fact222 Shared02.fact349 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition381 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h877 : Nonempty ℕ := condition121
  let : Nonempty ℕ := h877
  have h876 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h876
private theorem fact382 : ¬(PreconnectedSpace (sp7)) :=
  have _h875 : Nonempty ℝ := condition168
  have _h878 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition381
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact383 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h881 : Nonempty ℝ := condition168
  have _h882 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition381
  propLogic105 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact384 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic151 _ _ _ Shared03.fact416 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact385 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact386 : T1Space (sp7) :=
  propLogic150 _ _ _ Shared03.fact257 Shared03.fact407 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact387 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact229 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact388 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic31 _ _ _ fact386 fact387 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact389 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact390 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact231 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact392 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact218 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact393 : ¬(DiscreteTopology (sp7)) :=
  propLogic149 _ _ _ Shared03.fact196 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact394 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact213 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact395 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic150 _ _ _ Shared03.fact246 Shared03.fact395 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact396 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact397 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact382 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact398 : ¬(CompactSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact178 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact399 : LocallyCompactSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact206 Shared03.fact412 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact400 : SigmaCompactSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact225 Shared03.fact431 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact401 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic149 _ _ _ Shared03.fact211 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact402 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic152 _ _ _ Shared03.fact399 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact403 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h923 : Nonempty ℝ := condition168
  have _h924 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition381
  propLogic228 _ _ _ Shared03.fact209 Shared03.fact416 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact404 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact405 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic146 _ _ _ _ _ _ _ Shared03.fact220 Shared03.fact404 Shared03.fact425 Shared03.fact388 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact406 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact407 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic154 _ _ _ Shared03.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h935 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h934 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic254 (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact249 Shared03.fact408 Shared03.fact178 Shared03.fact365 h935
    exact h934
private theorem fact409 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic150 _ _ _ Shared03.fact188 Shared03.fact389 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact410 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact241 Shared03.fact386 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact411 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact244 Shared03.fact392 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact412 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact189 Shared03.fact383 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact263 Shared03.fact446 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact181 Shared03.fact379 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact415 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic150 _ _ _ Shared03.fact222 Shared03.fact428 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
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
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared01.fact229, Shared01.fact284, Shared01.fact272, fact77, fact78, Shared01.fact312, Shared01.fact311, Shared01.fact315, Shared01.fact321, Shared01.fact290, Shared01.fact247, Shared01.fact286, fact79, fact53, Shared01.fact261, Shared01.fact223, Shared01.fact267, Shared01.fact300, Shared01.fact280, Shared01.fact265, fact80, fact81, fact82, fact83, Shared01.fact288, fact84, Shared01.fact258, Shared01.fact243, Shared01.fact259, Shared01.fact238, Shared01.fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared01.fact229) (dec_true Shared01.fact284) (dec_true Shared01.fact272) (dec_false fact77) (dec_false fact78) (dec_false Shared01.fact312) (dec_false Shared01.fact311) (dec_false Shared01.fact315) (dec_false Shared01.fact321) (dec_false Shared01.fact290) (dec_false Shared01.fact247) (dec_false Shared01.fact286) (dec_false fact79) (dec_true fact53) (dec_false Shared01.fact261) (dec_false Shared01.fact223) (dec_false Shared01.fact267) (dec_true Shared01.fact300) (dec_false Shared01.fact280) (dec_false Shared01.fact265) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false Shared01.fact288) (dec_false fact84) (dec_false Shared01.fact258) (dec_false Shared01.fact243) (dec_false Shared01.fact259) (dec_false Shared01.fact238) (dec_false Shared01.fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared01.fact217, Shared01.fact298⟩, realises15⟩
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
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact139, fact140, fact141, fact142, fact143, fact134, fact144, fact145, fact147, fact148, fact149, fact150, fact151, fact154, fact153, fact138, fact155, fact156, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact134) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact154) (dec_false fact153) (dec_false fact138) (dec_true fact155) (dec_true fact156) (dec_true fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact159, fact160⟩, realises72⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared01.fact228, Shared01.fact227, Shared01.fact271, fact161, fact162, Shared01.fact257, Shared01.fact335, Shared01.fact336, Shared01.fact338, Shared01.fact334, Shared01.fact256, Shared01.fact332, Shared01.fact328, fact52, Shared01.fact260, Shared01.fact220, Shared01.fact266, Shared01.fact299, Shared01.fact279, Shared01.fact330, fact146, fact163, Shared01.fact292, fact164, Shared01.fact333, fact165, Shared01.fact326, Shared01.fact325, Shared01.fact327, Shared01.fact324, Shared01.fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared01.fact228) (dec_true Shared01.fact227) (dec_true Shared01.fact271) (dec_false fact161) (dec_false fact162) (dec_false Shared01.fact257) (dec_false Shared01.fact335) (dec_false Shared01.fact336) (dec_false Shared01.fact338) (dec_false Shared01.fact334) (dec_false Shared01.fact256) (dec_false Shared01.fact332) (dec_false Shared01.fact328) (dec_true fact52) (dec_false Shared01.fact260) (dec_false Shared01.fact220) (dec_false Shared01.fact266) (dec_true Shared01.fact299) (dec_false Shared01.fact279) (dec_false Shared01.fact330) (dec_false fact146) (dec_false fact163) (dec_false Shared01.fact292) (dec_false fact164) (dec_false Shared01.fact333) (dec_false fact165) (dec_false Shared01.fact326) (dec_false Shared01.fact325) (dec_true Shared01.fact327) (dec_true Shared01.fact324) (dec_true Shared01.fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared01.fact216, Shared01.fact293⟩, realises73⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact169, fact170, fact171, fact172, fact175, fact174, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact197, fact196, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact175) (dec_false fact174) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact196) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_true fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact202, fact203⟩, realises143⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact193, Shared03.fact192, Shared03.fact209, fact204, fact205, Shared03.fact229, Shared03.fact227, Shared03.fact231, Shared03.fact235, Shared03.fact218, Shared03.fact196, Shared03.fact213, Shared03.fact246, fact206, Shared03.fact194, Shared03.fact178, Shared03.fact206, Shared03.fact225, Shared03.fact211, Shared03.fact204, Shared03.fact203, Shared03.fact202, Shared03.fact268, Shared03.fact201, Shared03.fact215, Shared03.fact249, Shared03.fact188, Shared03.fact241, Shared03.fact244, Shared03.fact189, Shared03.fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact193) (dec_true Shared03.fact192) (dec_true Shared03.fact209) (dec_false fact204) (dec_false fact205) (dec_false Shared03.fact229) (dec_false Shared03.fact227) (dec_false Shared03.fact231) (dec_false Shared03.fact235) (dec_false Shared03.fact218) (dec_false Shared03.fact196) (dec_false Shared03.fact213) (dec_true Shared03.fact246) (dec_true fact206) (dec_false Shared03.fact194) (dec_false Shared03.fact178) (dec_true Shared03.fact206) (dec_true Shared03.fact225) (dec_false Shared03.fact211) (dec_false Shared03.fact204) (dec_true Shared03.fact203) (dec_true Shared03.fact202) (dec_true Shared03.fact268) (dec_true Shared03.fact201) (dec_false Shared03.fact215) (dec_true Shared03.fact249) (dec_true Shared03.fact188) (dec_true Shared03.fact241) (dec_true Shared03.fact244) (dec_true Shared03.fact189) (dec_true Shared03.fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact181, Shared03.fact222⟩, realises184⟩
-- 0000000000001000110000100011111: sum(real-line, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ → Bool))) := ⟨fact208, fact209, fact210, fact211, fact214, fact213, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  Core.mk_realises 2084769792 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact214) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238) (dec_true fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2084769792 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact240, fact241⟩, realises212⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact243, fact244, fact245, fact246, fact249, fact248, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact249) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact275, fact276⟩, realises217⟩
-- 0010000000001000110100100111111: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) := ⟨fact277, fact278, fact279, fact280, fact283, fact282, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  Core.mk_realises 2118848516 (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact283) (dec_false fact282) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, ⟨fact309, fact310⟩, realises218⟩
-- 0000000000001000110000100111111: sum(real-line, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact312, fact313, fact314, fact315, fact318, fact317, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  Core.mk_realises 2118324224 (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact318) (dec_false fact317) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact344, fact345⟩, realises220⟩
-- 0000000000001000110100100111111: sum(real-line, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) := ⟨fact347, fact348, fact349, fact350, fact353, fact352, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  Core.mk_realises 2118848512 (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact353) (dec_false fact352) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact379, fact380⟩, realises221⟩
-- 0000000000001000110100000111111: sum(real-line, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(PreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact382, fact383, fact384, fact385, fact388, fact387, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  Core.mk_realises 2114654208 (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact388) (dec_false fact387) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact414, fact415⟩, realises222⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
