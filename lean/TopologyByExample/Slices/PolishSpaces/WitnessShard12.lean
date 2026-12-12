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
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev sp1 := (ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))
private noncomputable abbrev sp2 := (ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))
private noncomputable abbrev sp3 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp4 := (ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private noncomputable abbrev sp6 := (ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp7 := (ℝ) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp8 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.CombSpace := by
  have h2 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℕ → ℝ) := by
  have h4 : Nonempty (ℕ → ℝ) := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp3)) :=
  have _h3 : Nonempty TopologyByExample.CombSpace := condition0
  have _h5 : Nonempty (ℕ → ℝ) := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h8 : Nonempty TopologyByExample.CombSpace := condition0
  have _h9 : Nonempty (ℕ → ℝ) := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic83 _ _ _ Shared02.fact490 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact37 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact43 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact40 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(DiscreteTopology (sp3)) :=
  propLogic81 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact38 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact15 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact17 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact473 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact492 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact502 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact35 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic82 _ _ _ Shared03.fact28 Shared01.fact391 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h48 : Nonempty TopologyByExample.CombSpace := condition0
  have _h49 : Nonempty (ℕ → ℝ) := condition1
  propLogic162 _ _ _ Shared03.fact24 Shared01.fact394 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared02.fact500 Shared03.fact32 Shared01.fact390 Shared03.fact13 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic135 _ _ _ Shared03.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : SecondCountableTopology (sp3) :=
  propLogic79 _ _ _ Shared03.fact10 Shared02.fact498 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic81 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h64 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h59 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact27 fact28 h64
  exact h59
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact484 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact483 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact481 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact33 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared02.fact510 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact4 Shared02.fact475 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact41 Shared02.fact500 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty (sp3) := by
  have h79 : Nonempty TopologyByExample.CombSpace := condition0
  let : Nonempty TopologyByExample.CombSpace := h79
  have h78 : Nonempty (sp3) := inferInstance
  exact h78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty Bool := by
  have h82 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h82
  have h81 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h82
    exact (inferInstance))
  exact h81
private theorem fact38 : ¬(PreconnectedSpace (sp0)) :=
  have _h80 : Nonempty (sp3) := condition36
  have _h83 : Nonempty Bool := condition37
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h86 : Nonempty (sp3) := condition36
  have _h87 : Nonempty Bool := condition37
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic81 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic81 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic81 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic81 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic81 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic81 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact51 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact53 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact54 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact55 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic81 _ _ _ fact19 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared01.fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact57 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic105 _ _ _ Shared02.fact529 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h126 : Nonempty (sp3) := condition36
  have _h127 : Nonempty Bool := condition37
  propLogic162 _ _ _ fact4 Shared02.fact536 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ fact35 Shared03.fact252 fact21 Shared03.fact243 fact24 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp3)) (Y := (Bool)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic132 _ _ _ Shared01.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact63 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ fact27 Shared03.fact251 («conditional_rule.sum-second-countable» (X := (sp3)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic81 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h142 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h137 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact63 fact64 h142
  exact h137
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic81 _ _ _ fact30 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ fact31 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ fact32 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ fact33 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ fact34 Shared03.fact244 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact71 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ fact35 Shared03.fact252 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty (ℕ → Bool) := by
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  exact h156
private theorem fact73 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h157 : Nonempty (ℕ → Bool) := condition72
  have _h158 : Nonempty (ℕ → ℝ) := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h161 : Nonempty (ℕ → Bool) := condition72
  have _h162 : Nonempty (ℕ → ℝ) := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact75 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact76 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ Shared02.fact491 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact77 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact78 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact79 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic81 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact80 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic82 _ _ _ Shared03.fact275 Shared01.fact391 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nontrivial (ℕ → ℝ) := by
  have h178 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h178
private theorem fact82 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h177 : Nonempty (ℕ → Bool) := condition72
  have _h179 : Nontrivial (ℕ → ℝ) := condition81
  propLogic237 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact250 Shared01.fact379 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact83 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact85 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic135 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h188 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h187 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) Shared02.fact499 Shared02.fact488 h188
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty (ℕ → ℕ) := by
  have h191 : Nonempty (ℕ → ℕ) := inferInstance
  exact h191
private theorem fact88 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h190 : Nonempty (ℕ → ℝ) := condition1
  have _h192 : Nonempty (ℕ → ℕ) := condition87
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact89 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h195 : Nonempty (ℕ → ℝ) := condition1
  have _h196 : Nonempty (ℕ → ℕ) := condition87
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact90 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact91 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact92 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact490 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact93 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact94 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact506 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact95 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact504 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact96 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact508 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact97 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact512 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact99 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact100 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact495 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact101 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact89 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact102 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact103 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact104 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact105 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic69 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact106 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic103 _ _ _ Shared01.fact390 Shared02.fact255 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact107 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic72 _ _ _ Shared01.fact391 Shared02.fact256 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h235 : Nontrivial (ℕ → ℝ) := condition81
  have _h236 : Nonempty (ℕ → ℕ) := condition87
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact379 Shared02.fact269 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact110 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic56 _ _ _ Shared02.fact479 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact112 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic63 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact113 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic103 _ _ _ Shared02.fact498 Shared02.fact262 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact487 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h251 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h246 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact113 fact114 h251
  exact h246
private theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact484 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact483 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact481 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ Shared02.fact510 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic103 _ _ _ Shared02.fact475 Shared02.fact233 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact121 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic103 _ _ _ Shared02.fact500 Shared02.fact264 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact122 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic42 _ _ Shared02.fact409 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact123 : T1Space (ℕ → ℝ) :=
  propLogic42 _ _ Shared02.fact439 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact124 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic0 _ _ _ fact123 Shared02.fact506 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact125 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic5 _ _ Shared02.fact490 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact126 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact127 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic284 _ _ _ _ Shared02.fact416 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h275 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h274 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) Shared02.fact498 Shared02.fact487 h275
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty Circle := by
  have h278 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h279 : Nonempty Circle := condition129
  let : Nonempty Circle := h279
  have h277 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty ℝ := by
  have h281 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h281
private theorem fact132 : ¬(PreconnectedSpace (sp5)) :=
  have _h280 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition130
  have _h282 : Nonempty ℝ := condition131
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h285 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition130
  have _h286 : Nonempty ℝ := condition131
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact134 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic81 _ _ _ Shared00.fact577 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact135 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact136 : T1Space (sp5) :=
  propLogic79 _ _ _ Shared00.fact584 Shared02.fact439 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact138 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact139 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact140 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact143 : ¬(DiscreteTopology (sp5)) :=
  propLogic83 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact144 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact145 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ Shared00.fact567 Shared02.fact421 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact146 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact148 : ¬(CompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact149 : LocallyCompactSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact576 Shared02.fact425 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact150 : SigmaCompactSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact581 Shared02.fact436 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact151 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact152 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic82 _ _ _ Shared00.fact574 Shared02.fact423 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact153 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h327 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition130
  have _h328 : Nonempty ℝ := condition131
  propLogic162 _ _ _ Shared00.fact577 Shared02.fact427 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact154 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact153 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact155 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ _ Shared00.fact553 Shared02.fact411 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact157 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic132 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact158 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared00.fact578 Shared02.fact433 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact159 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic81 _ _ _ Shared00.fact564 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h343 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h338 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact158 fact159 h343
  exact h338
private theorem fact161 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact562 Shared02.fact415 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact162 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact565 Shared02.fact420 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact163 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact561 Shared02.fact413 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact164 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact587 Shared02.fact443 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact165 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact551 Shared02.fact405 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact166 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ Shared00.fact579 Shared02.fact434 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty Unit := by
  have h358 : Nonempty Unit := inferInstance
  exact h358
private theorem fact168 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h357 : Nonempty ℝ := condition131
  have _h359 : Nonempty Unit := condition167
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact169 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h362 : Nonempty ℝ := condition131
  have _h363 : Nonempty Unit := condition167
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact170 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact427 Shared00.fact278 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact171 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact172 : T1Space (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact439 Shared00.fact288 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact173 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact174 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic0 _ _ _ fact172 fact173 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact175 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact176 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact177 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact178 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact179 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact180 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact181 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact421 Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact182 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact183 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact184 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic109 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact185 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact425 Shared00.fact277 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact186 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact436 Shared00.fact287 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic30 _ _ _ Shared00.fact281 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact188 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic285 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h404 : Nonempty ℝ := condition131
  have _h405 : Nonempty Unit := condition167
  propLogic164 _ _ _ _ _ Shared02.fact440 Shared00.fact289 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact190 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact191 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic31 _ _ _ Shared02.fact411 Shared00.fact269 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact192 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic111 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact194 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) :=
  have _h416 : Nonempty Unit := condition167
  propLogic188 _ _ _ _ _ Shared02.fact410 Shared02.fact422 Shared00.fact265 Shared02.fact404 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (Unit)))
private theorem fact195 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact412 Shared00.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact196 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact415 Shared00.fact272 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact197 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact420 Shared00.fact273 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact198 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact413 Shared00.fact270 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact199 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact443 Shared00.fact290 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact405 Shared00.fact268 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact201 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic113 _ _ _ Shared02.fact434 Shared00.fact286 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty (ℝ ⊕ Unit) := by
  have h435 : Nonempty ℝ := condition131
  let : Nonempty ℝ := h435
  have h434 : Nonempty (ℝ ⊕ Unit) := inferInstance
  exact h434
private theorem fact203 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h433 : Nonempty (ℕ → ℕ) := condition87
  have _h436 : Nonempty (ℝ ⊕ Unit) := condition202
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact204 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h439 : Nonempty (ℕ → ℕ) := condition87
  have _h440 : Nonempty (ℝ ⊕ Unit) := condition202
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact205 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact207 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared02.fact266 fact172 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact208 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact173 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact209 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic0 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact210 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact175 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact211 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact176 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact212 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact177 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact214 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact215 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact180 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact216 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact40 fact181 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact217 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact218 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact219 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact220 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact221 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic81 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact222 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic83 _ _ _ fact187 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact223 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic105 _ _ _ fact188 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h481 : Nonempty (ℕ → ℕ) := condition87
  have _h482 : Nonempty (ℝ ⊕ Unit) := condition202
  propLogic162 _ _ _ Shared00.fact45 fact170 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact226 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic9 _ _ _ Shared00.fact18 fact191 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact228 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic135 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact229 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared02.fact233 fact200 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact230 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact31 fact195 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h497 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h492 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic286 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact229 fact230 fact226 fact220 h497
    exact h492
private theorem fact232 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact26 fact196 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact233 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact32 fact197 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact234 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact21 fact198 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact235 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared00.fact60 fact199 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact236 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic79 _ _ _ Shared02.fact264 fact201 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nonempty ℕ := by
  have h510 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h510
  have h509 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h510
    exact (inferInstance))
  exact h509
private theorem fact238 : ¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h511 : Nonempty ℕ := condition237
  have _h512 : Nonempty (ℕ → ℝ) := condition1
  propLogic81 _ _ _ Shared02.fact108 («conditional_rule.product-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact239 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h515 : Nonempty ℕ := condition237
  have _h516 : Nonempty (ℕ → ℝ) := condition1
  propLogic81 _ _ _ Shared00.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact240 : LocallyConnectedSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared03.fact400 Shared01.fact394 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact241 : ¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic134 _ _ _ Shared02.fact107 Shared01.fact402 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ) × (ℕ → ℝ))))
private theorem fact243 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h525 : Nonempty ℕ := condition237
  have _h526 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared02.fact506 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact244 : ¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h529 : Nonempty ℕ := condition237
  have _h530 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared02.fact504 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact245 : ¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h533 : Nonempty ℕ := condition237
  have _h534 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared02.fact508 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact246 : ¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h537 : Nonempty ℕ := condition237
  have _h538 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared02.fact512 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact247 : ¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h541 : Nonempty ℕ := condition237
  have _h542 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared01.fact398 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact248 : ¬(DiscreteTopology ((ℕ) × (ℕ → ℝ))) :=
  have _h545 : Nonempty ℕ := condition237
  propLogic52 _ _ Shared01.fact387 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact249 : ¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h548 : Nonempty ℕ := condition237
  have _h549 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact495 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact250 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ))) :=
  have _h552 : Nonempty ℕ := condition237
  have _h553 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact490 («conditional_rule.product-has-countable-dispersion-set-reflection» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact251 : ¬(ContractibleSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic81 _ _ _ Shared00.fact15 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact252 : ¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ))) :=
  propLogic135 _ _ _ Shared02.fact122 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact253 : ¬(CompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h560 : Nonempty ℕ := condition237
  have _h561 : Nonempty (ℕ → ℝ) := condition1
  propLogic81 _ _ _ Shared03.fact359 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact254 : ¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h564 : Nonempty ℕ := condition237
  have _h565 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact492 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact255 : ¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h568 : Nonempty ℕ := condition237
  have _h569 : Nonempty (ℕ → ℝ) := condition1
  propLogic83 _ _ _ Shared02.fact502 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact256 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic105 _ _ _ Shared01.fact390 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact257 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic83 _ _ _ Shared01.fact391 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact258 : TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared00.fact217 Shared01.fact392 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact259 : TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared00.fact204 Shared01.fact374 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic277 _ _ _ _ _ Shared03.fact357 Shared02.fact479 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact261 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared03.fact388 Shared01.fact373 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h584 : Nonempty ℕ := condition237
  have _h585 : Nonempty (ℕ → ℝ) := condition1
  propLogic135 _ _ _ Shared02.fact154 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact263 : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared03.fact393 Shared02.fact498 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact264 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) :=
  have _h591 : Nonempty ℕ := condition237
  have _h592 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact487 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := by
  have h594 : (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ) × (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
  have h587 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) fact263 fact264 h594
  exact h587
private theorem fact266 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h596 : Nonempty ℕ := condition237
  have _h597 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact484 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact267 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h600 : Nonempty ℕ := condition237
  have _h601 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact483 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact268 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h604 : Nonempty ℕ := condition237
  have _h605 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact481 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact269 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h608 : Nonempty ℕ := condition237
  have _h609 : Nonempty (ℕ → ℝ) := condition1
  propLogic132 _ _ _ Shared02.fact510 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared03.fact361 Shared02.fact475 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact271 : TopologicalSpace.SeparableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic9 _ _ _ Shared03.fact407 Shared02.fact500 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty TopologyByExample.MetricFan := by
  have h617 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h617
private theorem fact273 : ¬(PreconnectedSpace (sp4)) :=
  have _h616 : Nonempty ℝ := condition131
  have _h618 : Nonempty TopologyByExample.MetricFan := condition272
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h621 : Nonempty ℝ := condition131
  have _h622 : Nonempty TopologyByExample.MetricFan := condition272
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact211 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact277 : T1Space (sp4) :=
  propLogic103 _ _ _ Shared02.fact439 Shared03.fact203 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic0 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact284 : ¬(DiscreteTopology (sp4)) :=
  propLogic69 _ _ _ Shared03.fact199 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact285 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic59 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic103 _ _ _ Shared02.fact421 Shared03.fact207 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact288 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact289 : ¬(CompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact180 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact291 : SigmaCompactSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact436 Shared03.fact216 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact212 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact293 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic104 _ _ _ Shared03.fact208 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact294 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h663 : Nonempty ℝ := condition131
  have _h664 : Nonempty TopologyByExample.MetricFan := condition272
  propLogic202 _ _ _ Shared02.fact427 Shared03.fact211 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact295 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic161 _ _ _ _ _ _ _ Shared02.fact433 Shared03.fact201 Shared03.fact187 Shared03.fact199 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact214 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h675 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)))
    have h674 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic259 (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 Shared03.fact210 Shared02.fact404 Shared03.fact186 h675
    exact h674
private theorem fact300 : TopologyByExample.EmbeddableInRealLine (sp4) :=
  propLogic103 _ _ _ Shared02.fact412 Shared03.fact204 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact301 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact415 Shared03.fact198 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact302 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact420 Shared03.fact205 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact413 Shared03.fact194 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact443 Shared03.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact405 Shared03.fact189 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact306 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic103 _ _ _ Shared02.fact434 Shared03.fact215 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h691 : Nonempty ℝ := condition131
  have _h692 : Nonempty ℕ := condition237
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact308 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h695 : Nonempty ℝ := condition131
  have _h696 : Nonempty ℕ := condition237
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact309 : LocallyConnectedSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact427 Shared03.fact400 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact310 : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact307 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact311 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact439 Shared03.fact397 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact312 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact313 : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ))) :=
  propLogic0 _ _ _ fact311 fact312 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact314 : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact315 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact316 : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ)))
private theorem fact318 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact319 : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic59 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ)))
private theorem fact320 : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact421 Shared03.fact385 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ)))
private theorem fact321 : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact322 : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic5 _ _ fact307 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact323 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic69 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact324 : LocallyCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact425 Shared03.fact401 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact325 : SigmaCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact436 Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact326 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic69 _ _ _ Shared02.fact148 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact327 : TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ)) :=
  propLogic104 _ _ _ Shared03.fact389 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact328 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h737 : Nonempty ℝ := condition131
  have _h738 : Nonempty ℕ := condition237
  propLogic164 _ _ _ _ _ Shared02.fact440 Shared03.fact413 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact329 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact328 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact330 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic56 _ _ _ Shared02.fact411 Shared03.fact369 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact332 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic63 _ _ _ Shared02.fact154 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h749 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder)))
    have h748 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := propLogic259 (CompactSpace ℕ) (CompactSpace ℝ) (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 Shared00.fact220 Shared02.fact404 Shared03.fact359 h749
    exact h748
private theorem fact334 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact412 Shared03.fact375 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ)))
private theorem fact335 : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact415 Shared03.fact376 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ)))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact420 Shared03.fact381 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact413 Shared03.fact372 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact338 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact443 Shared03.fact420 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact405 Shared03.fact361 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact340 : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic103 _ _ _ Shared02.fact434 Shared03.fact407 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition341 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := by
  have h767 : Nonempty TopologyByExample.MetricFan := condition272
  let : Nonempty TopologyByExample.MetricFan := h767
  have h768 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h768
  have h766 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := inferInstance
  exact h766
private theorem fact342 : ¬(PreconnectedSpace (sp1)) :=
  have _h765 : Nonempty ℝ := condition131
  have _h769 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition341
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact343 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h772 : Nonempty ℝ := condition131
  have _h773 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition341
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact344 : ¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h777 : Nonempty TopologyByExample.MetricFan := condition272
  have _h778 : Nonempty (ℕ → Bool) := condition72
  propLogic83 _ _ _ Shared03.fact284 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact345 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic183 _ _ _ fact344 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact347 : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact203 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact348 : T1Space (sp1) :=
  propLogic181 _ _ _ Shared02.fact439 fact347 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact350 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic0 _ _ _ fact348 fact349 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact351 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact352 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact354 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h799 : Nonempty TopologyByExample.MetricFan := condition272
  have _h800 : Nonempty (ℕ → Bool) := condition72
  propLogic83 _ _ _ Shared03.fact292 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact355 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic183 _ _ _ fact354 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact356 : ¬(DiscreteTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h805 : Nonempty (ℕ → Bool) := condition72
  propLogic52 _ _ Shared03.fact199 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact357 : ¬(DiscreteTopology (sp1)) :=
  propLogic183 _ _ _ fact356 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact359 : TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  have _h812 : Nonempty TopologyByExample.MetricFan := condition272
  have _h813 : Nonempty (ℕ → Bool) := condition72
  propLogic287 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared03.fact218 Shared03.fact384 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact360 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic181 _ _ _ Shared02.fact421 fact359 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact361 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact362 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact363 : ¬(CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h822 : Nonempty TopologyByExample.MetricFan := condition272
  have _h823 : Nonempty (ℕ → Bool) := condition72
  propLogic81 _ _ _ Shared03.fact186 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact364 : ¬(CompactSpace (sp1)) :=
  propLogic183 _ _ _ fact363 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact365 : ¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h828 : Nonempty TopologyByExample.MetricFan := condition272
  have _h829 : Nonempty (ℕ → Bool) := condition72
  propLogic135 _ _ _ Shared03.fact180 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact366 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic183 _ _ _ fact365 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact367 : SigmaCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact216 Shared03.fact296 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact368 : SigmaCompactSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact436 fact367 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact369 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic82 _ _ _ Shared03.fact212 Shared03.fact405 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact370 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic183 _ _ _ fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact371 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic83 _ _ _ Shared03.fact275 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact372 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic215 _ _ _ Shared02.fact423 fact371 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact373 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h845 : Nonempty ℝ := condition131
  have _h846 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition341
  propLogic202 _ _ _ Shared02.fact427 fact344 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact374 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact375 : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact201 Shared03.fact289 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact376 : SecondCountableTopology (sp1) :=
  propLogic181 _ _ _ Shared02.fact433 fact375 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact377 : T2Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact202 Shared02.fact302 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact378 : T2Space (sp1) :=
  propLogic181 _ _ _ Shared02.fact438 fact377 («conditional_rule.sum-t2» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact368 fact376 fact378 fact366 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact380 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact381 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h864 : Nonempty TopologyByExample.MetricFan := condition272
  have _h865 : Nonempty (ℕ → Bool) := condition72
  propLogic132 _ _ _ Shared02.fact345 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact382 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic187 _ _ _ fact381 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact383 : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact191 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h872 : (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h1
      let : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h2
      let : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder)
    have h869 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := propLogic11 (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) fact383 fact375 fact347 h872
    exact h869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h873 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)))
    have h868 : ∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder := propLogic288 (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) (CompactSpace ℝ) (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 fact384 Shared02.fact404 fact363 h873
    exact h868
private theorem fact386 : TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact383 fact375 fact347 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact387 : TopologyByExample.EmbeddableInRealLine (sp1) :=
  propLogic181 _ _ _ Shared02.fact412 fact386 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact388 : LindelofSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic289 _ _ _ _ _ Shared03.fact209 Shared03.fact241 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact389 : TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact388 fact383 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact390 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact415 fact389 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact391 : TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact392 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact420 fact391 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact393 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact194 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact394 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact413 fact393 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact395 : NormalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic290 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact197 Shared03.fact196 Shared03.fact241 Shared03.fact288 Shared03.fact289 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic31 _ _ _ fact395 fact391 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact397 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact443 fact396 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact189 Shared03.fact245 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact405 fact398 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact400 : TopologicalSpace.SeparableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic9 _ _ _ Shared03.fact215 Shared03.fact253 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact401 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic181 _ _ _ Shared02.fact434 fact400 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition402 : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h909 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h909
  have h910 : Nonempty ℕ := condition237
  let : Nonempty ℕ := h910
  have h908 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h908
private theorem fact403 : ¬(PreconnectedSpace (sp7)) :=
  have _h907 : Nonempty ℝ := condition131
  have _h911 : Nonempty ((ℕ → Bool) × (ℕ)) := condition402
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact404 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h914 : Nonempty ℝ := condition131
  have _h915 : Nonempty ((ℕ → Bool) × (ℕ)) := condition402
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact405 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic183 _ _ _ Shared01.fact351 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact406 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact407 : T1Space (sp7) :=
  propLogic181 _ _ _ Shared02.fact439 Shared01.fact334 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact408 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact409 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact407 fact408 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact410 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact411 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact413 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic183 _ _ _ Shared01.fact359 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact414 : ¬(DiscreteTopology (sp7)) :=
  propLogic183 _ _ _ Shared01.fact329 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact415 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact416 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic181 _ _ _ Shared02.fact421 Shared01.fact341 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact417 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact419 : ¬(CompactSpace (sp7)) :=
  propLogic183 _ _ _ Shared01.fact308 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact420 : LocallyCompactSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact425 Shared01.fact349 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact421 : SigmaCompactSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact436 Shared01.fact364 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact422 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic183 _ _ _ Shared01.fact355 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact423 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic215 _ _ _ Shared02.fact423 Shared01.fact344 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact424 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h956 : Nonempty ℝ := condition131
  have _h957 : Nonempty ((ℕ → Bool) × (ℕ)) := condition402
  propLogic202 _ _ _ Shared02.fact427 Shared01.fact351 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact425 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact426 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic14 _ _ _ Shared02.fact411 Shared01.fact317 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact427 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact428 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic187 _ _ _ Shared01.fact357 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h968 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h967 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic288 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 Shared01.fact345 Shared02.fact404 Shared01.fact308 h968
    exact h967
private theorem fact430 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic181 _ _ _ Shared02.fact412 Shared01.fact335 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact431 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact415 Shared01.fact327 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact432 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact420 Shared01.fact336 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact433 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact413 Shared01.fact320 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact443 Shared01.fact372 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact435 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact405 Shared01.fact311 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact436 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic181 _ _ _ Shared02.fact434 Shared01.fact361 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition437 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h986 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h986
  have h985 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h985
private theorem fact438 : ¬(PreconnectedSpace (sp8)) :=
  have _h984 : Nonempty ℝ := condition131
  have _h987 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition437
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact439 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h990 : Nonempty ℝ := condition131
  have _h991 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition437
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact440 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic183 _ _ _ Shared03.fact403 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact441 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact438 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact442 : T1Space (sp8) :=
  propLogic181 _ _ _ Shared02.fact439 Shared03.fact398 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact443 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact444 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic0 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp8)))
private theorem fact445 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact446 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact448 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact449 : ¬(DiscreteTopology (sp8)) :=
  propLogic182 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact450 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact451 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  propLogic181 _ _ _ Shared02.fact421 Shared03.fact386 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact452 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact439 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact453 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact438 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact454 : ¬(CompactSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact455 : LocallyCompactSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact425 Shared03.fact402 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact456 : SigmaCompactSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact436 Shared03.fact410 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact457 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic182 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact458 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic184 _ _ _ Shared03.fact390 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact459 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h1032 : Nonempty ℝ := condition131
  have _h1033 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition437
  propLogic202 _ _ _ Shared02.fact427 Shared03.fact403 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact460 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact459 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact461 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact411 Shared03.fact370 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact462 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact463 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic211 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1044 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder)))
    have h1043 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := propLogic288 (CompactSpace ((ℕ → Bool) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 Shared03.fact399 Shared02.fact404 Shared03.fact360 h1044
    exact h1043
private theorem fact465 : TopologyByExample.EmbeddableInRealLine (sp8) :=
  propLogic181 _ _ _ Shared02.fact412 Shared03.fact379 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact466 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact415 Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact467 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact420 Shared03.fact382 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact468 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact413 Shared03.fact373 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact469 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact443 Shared03.fact421 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact470 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact405 Shared03.fact362 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact471 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic181 _ _ _ Shared02.fact434 Shared03.fact408 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h1062 : Nonempty ℕ := condition237
  let : Nonempty ℕ := h1062
  have h1061 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h1061
private theorem fact473 : ¬(PreconnectedSpace (sp6)) :=
  have _h1060 : Nonempty ℝ := condition131
  have _h1063 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition472
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact474 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h1066 : Nonempty ℝ := condition131
  have _h1067 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition472
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact475 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic183 _ _ _ Shared01.fact479 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact476 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact477 : T1Space (sp6) :=
  propLogic181 _ _ _ Shared02.fact439 Shared01.fact468 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact478 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact479 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic0 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact480 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact481 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact482 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact483 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact484 : ¬(DiscreteTopology (sp6)) :=
  propLogic182 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact485 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact486 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic181 _ _ _ Shared02.fact421 Shared01.fact459 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact487 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact474 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact488 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact473 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact489 : ¬(CompactSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact490 : LocallyCompactSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact425 Shared01.fact475 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact491 : SigmaCompactSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact436 Shared01.fact488 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact492 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic182 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact493 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic184 _ _ _ Shared01.fact462 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact494 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h1108 : Nonempty ℝ := condition131
  have _h1109 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition472
  propLogic202 _ _ _ Shared02.fact427 Shared01.fact479 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact495 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact496 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic161 _ _ _ _ _ _ _ Shared02.fact433 Shared01.fact466 Shared01.fact484 Shared01.fact454 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact497 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact495 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact498 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic211 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1120 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∨ (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)))
    have h1119 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic288 (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 Shared01.fact469 Shared02.fact404 Shared01.fact442 h1120
    exact h1119
private theorem fact500 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic181 _ _ _ Shared02.fact412 Shared01.fact455 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact501 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact415 Shared01.fact452 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact502 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact420 Shared01.fact457 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact503 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact413 Shared01.fact450 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact504 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact443 Shared01.fact500 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact505 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact405 Shared01.fact448 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact506 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic181 _ _ _ Shared02.fact434 Shared01.fact486 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition507 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := by
  have h1138 : Nonempty (ℕ → ℕ) := condition87
  let : Nonempty (ℕ → ℕ) := h1138
  have h1137 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := inferInstance
  exact h1137
private theorem fact508 : ¬(PreconnectedSpace (sp2)) :=
  have _h1136 : Nonempty ℝ := condition131
  have _h1139 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition507
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact509 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h1142 : Nonempty ℝ := condition131
  have _h1143 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition507
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact510 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact511 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic183 _ _ _ fact510 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact512 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact508 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact513 : T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared02.fact266 Shared03.fact203 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact514 : T1Space (sp2) :=
  propLogic181 _ _ _ Shared02.fact439 fact513 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact515 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact516 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic0 _ _ _ fact514 fact515 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact517 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact518 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact520 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact521 : ¬(DiscreteTopology (sp2)) :=
  propLogic182 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact522 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact523 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact40 Shared03.fact207 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact524 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic181 _ _ _ Shared02.fact421 fact523 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact525 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact509 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact526 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact508 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact527 : ¬(CompactSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact528 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact529 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic183 _ _ _ fact528 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact530 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact531 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic183 _ _ _ fact530 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact532 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic182 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact533 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic104 _ _ _ Shared03.fact208 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact534 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic184 _ _ _ fact533 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact535 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h1196 : Nonempty ℝ := condition131
  have _h1197 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition507
  propLogic202 _ _ _ Shared02.fact427 fact510 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact536 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact535 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact537 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared02.fact262 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact538 : SecondCountableTopology (sp2) :=
  propLogic181 _ _ _ Shared02.fact433 fact537 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact539 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic57 _ _ Shared03.fact182 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact540 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic69 _ _ _ fact539 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact541 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic183 _ _ _ fact540 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact542 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic117 _ _ _ fact538 fact541 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact543 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact536 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact544 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic211 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1219 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)))
    have h1218 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := propLogic259 (CompactSpace TopologyByExample.MetricFan) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared00.fact43 Shared03.fact210 Shared00.fact3 Shared03.fact186 h1219
    exact h1218
private theorem fact546 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic59 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1222 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)))
    have h1217 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic288 (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact406 fact545 Shared02.fact404 fact546 h1222
    exact h1217
private theorem fact548 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact31 Shared03.fact204 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact549 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic181 _ _ _ Shared02.fact412 fact548 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact550 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact26 Shared03.fact198 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact551 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact415 fact550 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact552 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact32 Shared03.fact205 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact553 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact420 fact552 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact554 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact21 Shared03.fact194 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact555 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact413 fact554 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact556 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared00.fact60 Shared03.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact557 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact443 fact556 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact558 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared02.fact233 Shared03.fact189 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact559 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact405 fact558 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact560 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic103 _ _ _ Shared02.fact264 Shared03.fact215 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact561 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic181 _ _ _ Shared02.fact434 fact560 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
-- 0000000000000000000000000000000: sum(comb-space, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact6, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact29, fact28, fact30, fact31, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact6) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact34, fact35⟩, realises0⟩
-- 0000000000000000000100000000000: sum(sum(comb-space, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact38, fact39, fact40, fact41, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact42, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact65, fact64, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact42) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_false fact64) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact70, fact71⟩, realises23⟩
-- 0000000000000000000000100000000: sum(cantor-set, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact73, fact74, Shared02.fact494, fact75, fact76, Shared02.fact507, Shared02.fact505, Shared02.fact509, Shared02.fact513, Shared02.fact497, Shared02.fact486, Shared02.fact496, Shared02.fact491, fact77, fact78, Shared02.fact474, Shared02.fact493, Shared02.fact503, fact79, fact80, fact82, fact83, Shared02.fact480, fact84, fact85, fact86, Shared02.fact488, Shared02.fact485, Shared02.fact489, Shared02.fact482, Shared02.fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact73) (dec_false fact74) (dec_false Shared02.fact494) (dec_false fact75) (dec_false fact76) (dec_false Shared02.fact507) (dec_false Shared02.fact505) (dec_false Shared02.fact509) (dec_false Shared02.fact513) (dec_false Shared02.fact497) (dec_false Shared02.fact486) (dec_false Shared02.fact496) (dec_false Shared02.fact491) (dec_false fact77) (dec_false fact78) (dec_false Shared02.fact474) (dec_false Shared02.fact493) (dec_false Shared02.fact503) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_false fact83) (dec_true Shared02.fact480) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false Shared02.fact488) (dec_false Shared02.fact485) (dec_false Shared02.fact489) (dec_false Shared02.fact482) (dec_false Shared02.fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨Shared02.fact476, Shared02.fact501⟩, realises35⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact88, fact89, fact90, fact91, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact92, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact115, fact114, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact92) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact115) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact120, fact121⟩, realises39⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨Shared01.fact379, fact122, Shared01.fact394, fact124, fact125, Shared02.fact506, Shared02.fact504, Shared02.fact508, Shared02.fact512, Shared01.fact398, Shared01.fact387, Shared02.fact495, Shared02.fact490, fact126, fact127, Shared02.fact473, Shared02.fact492, Shared02.fact502, Shared01.fact390, Shared01.fact391, Shared01.fact392, Shared01.fact374, Shared02.fact479, Shared01.fact373, Shared01.fact397, fact128, Shared02.fact487, Shared02.fact484, Shared02.fact483, Shared02.fact481, Shared02.fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true Shared01.fact379) (dec_true fact122) (dec_true Shared01.fact394) (dec_false fact124) (dec_false fact125) (dec_false Shared02.fact506) (dec_false Shared02.fact504) (dec_false Shared02.fact508) (dec_false Shared02.fact512) (dec_false Shared01.fact398) (dec_false Shared01.fact387) (dec_false Shared02.fact495) (dec_false Shared02.fact490) (dec_true fact126) (dec_false fact127) (dec_false Shared02.fact473) (dec_false Shared02.fact492) (dec_false Shared02.fact502) (dec_true Shared01.fact390) (dec_false Shared01.fact391) (dec_true Shared01.fact392) (dec_true Shared01.fact374) (dec_true Shared02.fact479) (dec_true Shared01.fact373) (dec_false Shared01.fact397) (dec_false fact128) (dec_false Shared02.fact487) (dec_false Shared02.fact484) (dec_false Shared02.fact483) (dec_false Shared02.fact481) (dec_false Shared02.fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared02.fact475, Shared02.fact500⟩, realises48⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact132, fact133, fact134, fact135, fact138, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact160, fact159, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact138) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact159) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact165, fact166⟩, realises143⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact168, fact169, fact170, fact171, fact174, fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact174) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact200, fact201⟩, realises158⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact203, fact204, fact205, fact206, fact209, fact208, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact231, fact230, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_true fact231) (dec_true fact230) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact229, fact236⟩, realises178⟩
-- 0010000000000000001011110000000: product(discrete-naturals, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact265, fact264, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((ℕ) × (ℕ → ℝ)) = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  Core.mk_realises 15990788 (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact265) (dec_false fact264) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → ℝ)), inferInstance, ⟨fact270, fact271⟩, realises210⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact273, fact274, fact275, fact276, fact279, fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact279) (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact305, fact306⟩, realises217⟩
-- 0010000000001000110100100111111: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) := ⟨fact307, fact308, fact309, fact310, fact313, fact312, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  Core.mk_realises 2118848516 (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact313) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, ⟨fact339, fact340⟩, realises218⟩
-- 0000000000001000010000000111111: sum(real-line, product(metric-fan, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(PreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), @OrderTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) := ⟨fact342, fact343, fact345, fact346, fact350, fact349, fact351, fact352, fact353, fact355, fact357, fact358, fact360, fact361, fact362, fact364, fact366, fact368, fact370, fact372, fact373, fact374, fact379, fact380, fact382, fact385, fact387, fact390, fact392, fact394, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  Core.mk_realises 2114064384 (dec_false fact342) (dec_false fact343) (dec_false fact345) (dec_false fact346) (dec_false fact350) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact364) (dec_false fact366) (dec_true fact368) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact379) (dec_false fact380) (dec_false fact382) (dec_true fact385) (dec_true fact387) (dec_true fact390) (dec_true fact392) (dec_true fact394) (dec_true fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), inferInstance, ⟨fact399, fact401⟩, realises219⟩
-- 0000000000001000110000100111111: sum(real-line, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact403, fact404, fact405, fact406, fact409, fact408, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  Core.mk_realises 2118324224 (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact409) (dec_false fact408) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨fact435, fact436⟩, realises220⟩
-- 0000000000001000110100100111111: sum(real-line, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) := ⟨fact438, fact439, fact440, fact441, fact444, fact443, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  Core.mk_realises 2118848512 (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact444) (dec_false fact443) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_true fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_true fact468) (dec_true fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848512 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact470, fact471⟩, realises221⟩
-- 0000000000001000110100000111111: sum(real-line, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(PreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact473, fact474, fact475, fact476, fact479, fact478, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow ((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  Core.mk_realises 2114654208 (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact479) (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_false fact492) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_true fact500) (dec_true fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654208 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact505, fact506⟩, realises222⟩
-- 0000000000001000000100000111111: sum(real-line, sum(baire-space, metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(SigmaCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), @OrderTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact508, fact509, fact511, fact512, fact516, fact515, fact517, fact518, fact519, fact520, fact521, fact522, fact524, fact525, fact526, fact527, fact529, fact531, fact532, fact534, fact535, fact536, fact542, fact543, fact544, fact547, fact549, fact551, fact553, fact555, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  Core.mk_realises 2114457600 (dec_false fact508) (dec_false fact509) (dec_false fact511) (dec_false fact512) (dec_false fact516) (dec_false fact515) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact529) (dec_false fact531) (dec_false fact532) (dec_true fact534) (dec_false fact535) (dec_false fact536) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact547) (dec_true fact549) (dec_true fact551) (dec_true fact553) (dec_true fact555) (dec_true fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), inferInstance, ⟨fact559, fact561⟩, realises223⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
