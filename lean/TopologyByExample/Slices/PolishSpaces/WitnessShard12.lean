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
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
private noncomputable abbrev sp0 := (OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)
private noncomputable abbrev sp1 := ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev sp2 := (ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))
private noncomputable abbrev sp3 := (ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))
private noncomputable abbrev sp4 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp5 := (ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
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
private theorem fact2 : ¬(PreconnectedSpace (sp4)) :=
  have _h3 : Nonempty TopologyByExample.CombSpace := condition0
  have _h5 : Nonempty (ℕ → ℝ) := condition1
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h8 : Nonempty TopologyByExample.CombSpace := condition0
  have _h9 : Nonempty (ℕ → ℝ) := condition1
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact131 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic63 _ _ _ Shared00.fact293 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact149 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact144 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact150 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact147 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(DiscreteTopology (sp4)) :=
  propLogic61 _ _ _ Shared03.fact132 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact145 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact15 : ¬(ContractibleSpace (sp4)) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact17 : ¬(CompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact300 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact313 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic62 _ _ _ Shared03.fact135 Shared00.fact295 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h48 : Nonempty TopologyByExample.CombSpace := condition0
  have _h49 : Nonempty (ℕ → ℝ) := condition1
  propLogic152 _ _ _ Shared03.fact131 Shared00.fact303 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ Shared03.fact148 Shared00.fact312 Shared03.fact139 Shared00.fact294 Shared03.fact120 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic121 _ _ _ Shared03.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : SecondCountableTopology (sp4) :=
  propLogic60 _ _ _ Shared03.fact117 Shared00.fact310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic61 _ _ _ Shared03.fact133 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h64 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h59 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact27 fact28 h64
  exact h59
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact290 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact289 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact288 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact33 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared00.fact319 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic60 _ _ _ Shared03.fact111 Shared00.fact277 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic60 _ _ _ Shared03.fact148 Shared00.fact312 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty (sp4) := by
  have h79 : Nonempty TopologyByExample.CombSpace := condition0
  let : Nonempty TopologyByExample.CombSpace := h79
  have h78 : Nonempty (sp4) := inferInstance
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
private theorem fact38 : ¬(PreconnectedSpace (sp1)) :=
  have _h80 : Nonempty (sp4) := condition36
  have _h83 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h86 : Nonempty (sp4) := condition36
  have _h87 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic61 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp4)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic61 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic61 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp4)) (Y := (Bool)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (Bool)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp4)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic61 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp4)) (Y := (Bool)))
private theorem fact51 : ¬(ContractibleSpace (sp1)) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact53 : ¬(CompactSpace (sp1)) :=
  propLogic61 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact54 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic61 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact55 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic61 _ _ _ fact19 («conditional_rule.sum-sigma-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact57 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic105 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h126 : Nonempty (sp4) := condition36
  have _h127 : Nonempty Bool := condition37
  propLogic152 _ _ _ fact4 Shared02.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp4)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ fact35 Shared03.fact94 fact21 Shared03.fact38 fact24 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp4)) (Y := (Bool)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic123 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact63 : SecondCountableTopology (sp1) :=
  propLogic60 _ _ _ fact27 Shared03.fact56 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic61 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (sp4)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h142 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h137 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact63 fact64 h142
  exact h137
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic61 _ _ _ fact30 («conditional_rule.sum-dim-at-most-one» (X := (sp4)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact31 («conditional_rule.sum-finite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact32 («conditional_rule.sum-countable-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ fact33 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic60 _ _ _ fact34 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (sp4)) (Y := (Bool)))
private theorem fact71 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic60 _ _ _ fact35 Shared03.fact94 («conditional_rule.sum-separable» (X := (sp4)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty (ℕ → Bool) := by
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  exact h156
private theorem fact73 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h157 : Nonempty (ℕ → Bool) := condition72
  have _h158 : Nonempty (ℕ → ℝ) := condition1
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h161 : Nonempty (ℕ → Bool) := condition72
  have _h162 : Nonempty (ℕ → ℝ) := condition1
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact75 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic61 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact76 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact77 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact293 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact304 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact80 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact316 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact81 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact318 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact82 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact322 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic61 _ _ _ Shared03.fact93 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact84 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic61 _ _ _ Shared03.fact66 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact305 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact86 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact87 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact88 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact274 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact89 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact300 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact90 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact313 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic61 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact92 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic62 _ _ _ Shared03.fact67 Shared00.fact295 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nontrivial (ℕ → ℝ) := by
  have h202 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h202
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h201 : Nonempty (ℕ → Bool) := condition72
  have _h203 : Nontrivial (ℕ → ℝ) := condition93
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact100 Shared00.fact280 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact96 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared03.fact69 Shared00.fact281 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact98 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic121 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact99 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic60 _ _ _ Shared03.fact57 Shared00.fact310 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact100 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact292 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h218 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h213 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact99 fact100 h218
  exact h213
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact290 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact103 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact289 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact104 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact288 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact105 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact319 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic60 _ _ _ Shared03.fact40 Shared00.fact277 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact107 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic60 _ _ _ Shared03.fact95 Shared00.fact312 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nonempty (ℕ → ℕ) := by
  have h233 : Nonempty (ℕ → ℕ) := inferInstance
  exact h233
private theorem fact109 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h232 : Nonempty (ℕ → ℝ) := condition1
  have _h234 : Nonempty (ℕ → ℕ) := condition108
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h237 : Nonempty (ℕ → ℝ) := condition1
  have _h238 : Nonempty (ℕ → ℕ) := condition108
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact111 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact113 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact293 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact304 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact116 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact316 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact318 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact322 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact121 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact305 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact122 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact123 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact124 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic37 _ _ _ Shared02.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact127 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared00.fact294 Shared02.fact22 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared00.fact295 Shared02.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h277 : Nontrivial (ℕ → ℝ) := condition93
  have _h278 : Nonempty (ℕ → ℕ) := condition108
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact280 Shared02.fact43 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic36 _ _ _ Shared00.fact281 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact133 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact134 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared00.fact310 Shared02.fact28 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact292 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h293 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h288 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact134 fact135 h293
  exact h288
private theorem fact137 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact290 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact289 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact288 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic42 _ _ _ Shared00.fact319 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared00.fact277 Shared02.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact142 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic53 _ _ _ Shared00.fact312 Shared02.fact19 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition143 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := by
  have h308 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h308
  have h307 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  exact h307
private theorem fact144 : ¬(PreconnectedSpace (sp6)) :=
  have _h309 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h310 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h313 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h314 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact146 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact75 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact147 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact148 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic61 _ _ _ fact77 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact149 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact79 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact151 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact80 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic61 _ _ _ fact81 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact82 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ fact83 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact155 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ fact84 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic61 _ _ _ fact85 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact157 : ¬(ContractibleSpace (sp6)) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact158 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact159 : ¬(CompactSpace (sp6)) :=
  propLogic61 _ _ _ fact88 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact160 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact89 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact161 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact90 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact163 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic105 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h353 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h354 : Nonempty Bool := condition37
  propLogic152 _ _ _ fact75 Shared02.fact117 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact166 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic5 _ _ _ fact96 Shared03.fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact168 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic123 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact169 : SecondCountableTopology (sp6) :=
  propLogic60 _ _ _ fact99 Shared03.fact56 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic61 _ _ _ fact100 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h369 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h364 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact169 fact170 h369
  exact h364
private theorem fact172 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic61 _ _ _ fact102 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact103 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact174 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact104 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact105 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic60 _ _ _ fact106 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic60 _ _ _ fact107 Shared03.fact94 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact178 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h383 : Nonempty (ℕ → ℝ) := condition1
  have _h384 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h387 : Nonempty (ℕ → ℝ) := condition1
  have _h388 : Nonempty Bool := condition37
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact180 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic53 _ _ _ Shared00.fact303 Shared02.fact117 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact182 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact293 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact304 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact185 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact316 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact186 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact318 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact187 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact322 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact307 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact189 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact291 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact305 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact191 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact193 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact274 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact194 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact300 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact195 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact313 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic37 _ _ _ Shared02.fact122 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact197 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact112 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h427 : Nontrivial (ℕ → ℝ) := condition93
  have _h428 : Nonempty Bool := condition37
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact280 Shared03.fact86 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact200 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic36 _ _ _ Shared00.fact281 Shared03.fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact202 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic41 _ _ _ Shared02.fact126 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact203 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h439 : Nonempty Bool := condition37
  propLogic171 _ _ _ _ _ Shared00.fact280 Shared00.fact299 Shared03.fact43 Shared00.fact274 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact292 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact290 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact289 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact288 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic42 _ _ _ Shared00.fact319 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic53 _ _ _ Shared00.fact277 Shared03.fact39 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact210 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic53 _ _ _ Shared00.fact312 Shared03.fact94 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact211 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic45 _ _ Shared03.fact353 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact212 : T1Space (ℕ → ℝ) :=
  propLogic45 _ _ Shared03.fact375 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact213 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic13 _ _ _ fact212 Shared00.fact304 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact214 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic2 _ _ Shared00.fact293 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact215 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact216 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic270 _ _ _ _ Shared03.fact355 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact217 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact218 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h468 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h467 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) Shared00.fact310 Shared00.fact292 h468
  exact h467
private theorem fact220 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ Shared01.fact306 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact221 : T1Space (sp0) :=
  propLogic60 _ _ _ Shared02.fact334 fact220 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact222 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic173 _ _ _ Shared01.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact223 : ¬(DiscreteTopology (sp0)) :=
  propLogic61 _ _ _ Shared02.fact318 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact224 : ¬(Subsingleton (sp0)) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact225 : ¬(PreconnectedSpace (sp0)) :=
  propLogic249 _ _ _ _ fact221 fact222 fact224 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp0)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact227 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic61 _ _ _ Shared02.fact347 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact310 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic13 _ _ _ fact221 fact228 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp0)))
private theorem fact230 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic63 _ _ _ Shared01.fact302 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact231 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact315 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact316 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact318 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact313 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact236 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact311 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact237 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact286 («conditional_rule.sum-aspherical» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact238 : ¬(ContractibleSpace (sp0)) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (sp0)))
private theorem fact239 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact240 : CompactSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact307 Shared01.fact287 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact241 : LocallyCompactSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact343 Shared01.fact305 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact242 : SigmaCompactSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact357 Shared01.fact314 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact243 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact244 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact195 Shared01.fact301 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact245 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact246 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic210 _ _ _ _ _ _ _ Shared02.fact332 Shared01.fact296 Shared02.fact345 Shared02.fact318 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact248 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic121 _ _ _ Shared01.fact205 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact249 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic131 _ _ _ _ _ Shared02.fact307 Shared01.fact287 Shared01.fact300 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact250 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic63 _ _ _ Shared01.fact303 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact251 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic63 _ _ _ Shared01.fact299 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact252 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact322 Shared01.fact293 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact253 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact312 Shared01.fact298 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact254 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact370 Shared01.fact317 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact255 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact309 Shared01.fact290 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact256 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic60 _ _ _ Shared02.fact355 Shared01.fact295 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact257 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ Shared01.fact294 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact258 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ _ Shared01.fact306 Shared01.fact310 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact259 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ Shared01.fact302 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact260 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact261 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
private theorem fact262 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ Shared01.fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact263 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ _ fact262 Shared01.fact301 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact264 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact265 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h557 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h557
private theorem fact267 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h558 : Nonempty TopologyByExample.RealProjectivePlane := condition266
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty ℝ := by
  have h562 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition270 : Nonempty Unit := by
  have h564 : Nonempty Unit := inferInstance
  exact h564
private theorem fact271 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h563 : Nonempty ℝ := condition269
  have _h565 : Nonempty Unit := condition270
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h568 : Nonempty ℝ := condition269
  have _h569 : Nonempty Unit := condition270
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact273 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact364 Shared02.fact152 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact274 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact275 : T1Space (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact375 Shared02.fact161 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact277 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic13 _ _ _ fact275 fact276 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact278 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact279 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact280 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact282 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact358 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact283 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact284 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact348 Shared02.fact148 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact285 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact286 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact287 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact335 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact288 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact392 Shared02.fact151 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact289 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact397 Shared02.fact160 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact290 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic165 _ _ _ Shared02.fact155 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact291 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic272 _ _ _ Shared02.fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact292 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h610 : Nonempty ℝ := condition269
  have _h611 : Nonempty Unit := condition270
  propLogic175 _ _ _ _ _ Shared03.fact377 Shared02.fact162 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact294 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic24 _ _ _ Shared03.fact391 Shared02.fact143 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic230 _ _ _ Shared03.fact394 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact297 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) :=
  have _h622 : Nonempty Unit := condition270
  propLogic171 _ _ _ _ _ Shared03.fact354 Shared03.fact352 Shared02.fact139 Shared03.fact335 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (Unit)))
private theorem fact298 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact340 Shared02.fact138 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact299 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact343 Shared02.fact146 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact300 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact346 Shared02.fact147 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact301 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact341 Shared02.fact144 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact384 Shared02.fact163 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact337 Shared02.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact304 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic271 _ _ _ Shared03.fact371 Shared02.fact159 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (ℝ ⊕ Unit) := by
  have h641 : Nonempty ℝ := condition269
  let : Nonempty ℝ := h641
  have h640 : Nonempty (ℝ ⊕ Unit) := inferInstance
  exact h640
private theorem fact306 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h639 : Nonempty (ℕ → ℕ) := condition108
  have _h642 : Nonempty (ℝ ⊕ Unit) := condition305
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact307 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h645 : Nonempty (ℕ → ℕ) := condition108
  have _h646 : Nonempty (ℝ ⊕ Unit) := condition305
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact308 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact309 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact310 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact34 fact275 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact276 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact312 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic13 _ _ _ fact310 fact311 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact313 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact278 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact314 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact279 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact315 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact317 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact31 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact318 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact283 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact319 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact44 fact284 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact320 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact321 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact322 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact323 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact324 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic61 _ _ _ Shared02.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact325 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic63 _ _ _ fact290 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact326 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic105 _ _ _ fact291 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h687 : Nonempty (ℕ → ℕ) := condition108
  have _h688 : Nonempty (ℝ ⊕ Unit) := condition305
  propLogic152 _ _ _ Shared02.fact48 fact273 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact328 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact329 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic5 _ _ _ Shared02.fact24 fact294 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact330 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact331 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic121 _ _ _ Shared02.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact6 fact303 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact333 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact35 fact298 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h703 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h698 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic273 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact332 fact333 fact329 fact323 h703
    exact h698
private theorem fact335 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact30 fact299 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact36 fact300 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact25 fact301 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact338 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact56 fact302 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact339 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic60 _ _ _ Shared02.fact19 fact304 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition340 : Nonempty ℕ := by
  have h716 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h716
  have h715 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h716
    exact (inferInstance))
  exact h715
private theorem fact341 : ¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h717 : Nonempty ℕ := condition340
  have _h718 : Nonempty (ℕ → ℝ) := condition1
  propLogic61 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact342 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h721 : Nonempty ℕ := condition340
  have _h722 : Nonempty (ℕ → ℝ) := condition1
  propLogic61 _ _ _ Shared02.fact14 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact343 : LocallyConnectedSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared03.fact270 Shared00.fact303 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact344 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic2 _ _ Shared00.fact275 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
private theorem fact345 : ¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic120 _ _ _ Shared02.fact11 fact344 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact346 : ¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ) × (ℕ → ℝ))))
private theorem fact347 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h733 : Nonempty ℕ := condition340
  have _h734 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact304 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact348 : ¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h737 : Nonempty ℕ := condition340
  have _h738 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact316 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact349 : ¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h741 : Nonempty ℕ := condition340
  have _h742 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact318 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact350 : ¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h745 : Nonempty ℕ := condition340
  have _h746 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact322 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact351 : ¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h749 : Nonempty ℕ := condition340
  have _h750 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact307 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact352 : ¬(DiscreteTopology ((ℕ) × (ℕ → ℝ))) :=
  have _h753 : Nonempty ℕ := condition340
  propLogic39 _ _ Shared00.fact291 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact353 : ¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h756 : Nonempty ℕ := condition340
  have _h757 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact305 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact354 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared03.fact241 Shared00.fact277 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact355 : TopologicalSpace.SeparableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared03.fact279 Shared00.fact312 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact356 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic259 _ _ _ _ _ Shared03.fact236 Shared00.fact281 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact357 : ¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h767 : Nonempty ℕ := condition340
  have _h768 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact300 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact358 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ))) :=
  propLogic274 _ _ _ _ _ _ fact354 fact355 fact356 fact343 fact357 (fun _ _ _ _ _ ↦ «conditional_rule.polish-cdh-cds-locally-connected-implies-locally-compact» (X := ((ℕ) × (ℕ → ℝ))))
private theorem fact359 : ¬(ContractibleSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic61 _ _ _ Shared00.fact81 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact360 : ¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ))) :=
  propLogic121 _ _ _ Shared02.fact37 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact361 : ¬(CompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h776 : Nonempty ℕ := condition340
  have _h777 : Nonempty (ℕ → ℝ) := condition1
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact362 : ¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h780 : Nonempty ℕ := condition340
  have _h781 : Nonempty (ℕ → ℝ) := condition1
  propLogic63 _ _ _ Shared00.fact313 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact363 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic105 _ _ _ Shared00.fact294 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact364 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic63 _ _ _ Shared00.fact295 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact365 : TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared00.fact97 Shared00.fact299 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact366 : TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared00.fact74 fact218 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact367 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared02.fact327 fact217 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h794 : Nonempty ℕ := condition340
  have _h795 : Nonempty (ℕ → ℝ) := condition1
  propLogic121 _ _ _ Shared01.fact204 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact369 : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) :=
  propLogic5 _ _ _ Shared03.fact255 Shared00.fact310 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact370 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) :=
  have _h801 : Nonempty ℕ := condition340
  have _h802 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact292 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := by
  have h804 : (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ) × (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
  have h797 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := propLogic4 (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) fact369 fact370 h804
  exact h797
private theorem fact372 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h806 : Nonempty ℕ := condition340
  have _h807 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact290 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact373 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h810 : Nonempty ℕ := condition340
  have _h811 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact289 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact374 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h814 : Nonempty ℕ := condition340
  have _h815 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact288 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact375 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h818 : Nonempty ℕ := condition340
  have _h819 : Nonempty (ℕ → ℝ) := condition1
  propLogic123 _ _ _ Shared00.fact319 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition376 : Nonempty TopologyByExample.MetricFan := by
  have h823 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h823
private theorem fact377 : ¬(PreconnectedSpace (sp5)) :=
  have _h822 : Nonempty ℝ := condition269
  have _h824 : Nonempty TopologyByExample.MetricFan := condition376
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h827 : Nonempty ℝ := condition269
  have _h828 : Nonempty TopologyByExample.MetricFan := condition376
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic37 _ _ _ Shared01.fact148 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact381 : T1Space (sp5) :=
  propLogic53 _ _ _ Shared03.fact375 Shared03.fact329 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic13 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact384 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact388 : ¬(DiscreteTopology (sp5)) :=
  propLogic37 _ _ _ Shared01.fact136 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic42 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic53 _ _ _ Shared03.fact348 Shared01.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact391 : ¬(ContractibleSpace (sp5)) :=
  propLogic3 _ _ fact378 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact392 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact393 : ¬(CompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact288 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact394 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact304 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact395 : SigmaCompactSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact397 Shared03.fact297 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact396 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact323 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact397 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic56 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact398 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h869 : Nonempty ℝ := condition269
  have _h870 : Nonempty TopologyByExample.MetricFan := condition376
  propLogic241 _ _ _ Shared03.fact364 Shared01.fact148 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact399 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact400 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic151 _ _ _ _ _ _ _ Shared03.fact370 Shared03.fact300 Shared03.fact292 Shared01.fact136 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact401 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact402 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic41 _ _ _ Shared01.fact152 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h881 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)))
    have h880 : ∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder := propLogic239 (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact361 Shared01.fact147 Shared03.fact335 Shared03.fact288 h881
    exact h880
private theorem fact404 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic53 _ _ _ Shared03.fact340 Shared01.fact141 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact405 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact343 Shared01.fact135 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact406 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact346 Shared01.fact142 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact407 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact341 Shared03.fact307 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact408 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact384 Shared01.fact158 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact337 Shared03.fact294 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact410 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic53 _ _ _ Shared03.fact371 Shared03.fact327 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition411 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := by
  have h899 : Nonempty TopologyByExample.MetricFan := condition376
  let : Nonempty TopologyByExample.MetricFan := h899
  have h900 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h900
  have h898 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := inferInstance
  exact h898
private theorem fact412 : ¬(PreconnectedSpace (sp2)) :=
  have _h897 : Nonempty ℝ := condition269
  have _h901 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition411
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact413 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h904 : Nonempty ℝ := condition269
  have _h905 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition411
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact414 : ¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h909 : Nonempty TopologyByExample.MetricFan := condition376
  have _h910 : Nonempty (ℕ → Bool) := condition72
  propLogic63 _ _ _ Shared03.fact82 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact415 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic157 _ _ _ fact414 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact416 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic3 _ _ fact412 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact417 : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact329 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact418 : T1Space (sp2) :=
  propLogic156 _ _ _ Shared03.fact375 fact417 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact419 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact420 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic13 _ _ _ fact418 fact419 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact421 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact422 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact424 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h931 : Nonempty TopologyByExample.MetricFan := condition376
  have _h932 : Nonempty (ℕ → Bool) := condition72
  propLogic63 _ _ _ Shared03.fact93 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact425 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic157 _ _ _ fact424 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact426 : ¬(DiscreteTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h937 : Nonempty (ℕ → Bool) := condition72
  propLogic39 _ _ Shared01.fact136 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact427 : ¬(DiscreteTopology (sp2)) :=
  propLogic157 _ _ _ fact426 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact428 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic155 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact429 : TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  have _h944 : Nonempty TopologyByExample.MetricFan := condition376
  have _h945 : Nonempty (ℕ → Bool) := condition72
  propLogic275 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact296 Shared03.fact330 Shared03.fact76 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact430 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic156 _ _ _ Shared03.fact348 fact429 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact431 : ¬(ContractibleSpace (sp2)) :=
  propLogic3 _ _ fact413 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact432 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact433 : ¬(CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h954 : Nonempty TopologyByExample.MetricFan := condition376
  have _h955 : Nonempty (ℕ → Bool) := condition72
  propLogic61 _ _ _ Shared03.fact288 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact434 : ¬(CompactSpace (sp2)) :=
  propLogic157 _ _ _ fact433 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact435 : ¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h960 : Nonempty TopologyByExample.MetricFan := condition376
  have _h961 : Nonempty (ℕ → Bool) := condition72
  propLogic121 _ _ _ Shared03.fact304 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact436 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic157 _ _ _ fact435 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact437 : SigmaCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact297 Shared03.fact96 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact438 : SigmaCompactSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact397 fact437 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact439 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic62 _ _ _ Shared03.fact323 Shared03.fact84 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact440 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic157 _ _ _ fact439 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact441 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic63 _ _ _ Shared03.fact67 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact442 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic206 _ _ _ Shared03.fact359 fact441 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact443 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h977 : Nonempty ℝ := condition269
  have _h978 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition411
  propLogic241 _ _ _ Shared03.fact364 fact414 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact444 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact445 : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact300 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact446 : SecondCountableTopology (sp2) :=
  propLogic156 _ _ _ Shared03.fact370 fact445 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact447 : T2Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact302 Shared03.fact99 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact448 : T2Space (sp2) :=
  propLogic156 _ _ _ Shared03.fact374 fact447 («conditional_rule.sum-t2» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact449 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic118 _ _ _ _ _ fact438 fact446 fact448 fact436 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact450 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact451 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h996 : Nonempty TopologyByExample.MetricFan := condition376
  have _h997 : Nonempty (ℕ → Bool) := condition72
  propLogic123 _ _ _ Shared03.fact92 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact452 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic170 _ _ _ fact451 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact453 : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact311 Shared03.fact54 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1004 : (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h1
      let : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h2
      let : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder)
    have h1001 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := propLogic57 (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) fact453 fact445 fact417 h1004
    exact h1001
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1005 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)))
    have h1000 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic269 (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) (CompactSpace ℝ) (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact361 fact454 Shared03.fact335 fact433 h1005
    exact h1000
private theorem fact456 : TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic57 _ _ _ _ fact453 fact445 fact417 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact457 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic156 _ _ _ Shared03.fact340 fact456 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact458 : LindelofSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic276 _ _ _ _ _ Shared03.fact309 Shared03.fact44 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact459 : TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact458 fact453 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact460 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact343 fact459 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact461 : TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact462 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact346 fact461 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact463 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact307 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact464 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact341 fact463 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact465 : NormalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic277 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact319 Shared03.fact321 Shared03.fact44 Shared03.fact91 Shared03.fact57 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact466 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic24 _ _ _ fact465 fact461 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact467 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact384 fact466 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact468 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact294 Shared03.fact40 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact469 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact337 fact468 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact470 : TopologicalSpace.SeparableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared03.fact327 Shared03.fact95 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact471 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic156 _ _ _ Shared03.fact371 fact470 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := by
  have h1041 : Nonempty (ℕ → ℕ) := condition108
  let : Nonempty (ℕ → ℕ) := h1041
  have h1040 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := inferInstance
  exact h1040
private theorem fact473 : ¬(PreconnectedSpace (sp3)) :=
  have _h1039 : Nonempty ℝ := condition269
  have _h1042 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition472
  propLogic54 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact474 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h1045 : Nonempty ℝ := condition269
  have _h1046 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition472
  propLogic54 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact475 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic42 _ _ _ Shared02.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact476 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic157 _ _ _ fact475 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact477 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact478 : T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact34 Shared03.fact329 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact479 : T1Space (sp3) :=
  propLogic156 _ _ _ Shared03.fact375 fact478 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact480 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact379 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact481 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic13 _ _ _ fact479 fact480 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact482 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact377 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact483 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact381 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact485 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact395 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact486 : ¬(DiscreteTopology (sp3)) :=
  propLogic155 _ _ _ Shared03.fact358 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact487 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact368 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact488 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact44 Shared01.fact144 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact489 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic156 _ _ _ Shared03.fact348 fact488 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact490 : ¬(ContractibleSpace (sp3)) :=
  propLogic3 _ _ fact474 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact491 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact492 : ¬(CompactSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact335 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact493 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic42 _ _ _ Shared02.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact494 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic157 _ _ _ fact493 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact495 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic42 _ _ _ Shared02.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact496 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic157 _ _ _ fact495 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact497 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic155 _ _ _ Shared03.fact366 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact498 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic56 _ _ _ Shared01.fact145 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact499 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic158 _ _ _ fact498 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact500 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1099 : Nonempty ℝ := condition269
  have _h1100 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition472
  propLogic241 _ _ _ Shared03.fact364 fact475 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact501 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact502 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact28 Shared03.fact300 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact503 : SecondCountableTopology (sp3) :=
  propLogic156 _ _ _ Shared03.fact370 fact502 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact504 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic89 _ _ Shared03.fact291 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact505 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic37 _ _ _ fact504 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact506 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic157 _ _ _ fact505 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact507 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic104 _ _ _ fact503 fact506 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact508 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact509 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic160 _ _ _ Shared03.fact394 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1122 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)))
    have h1121 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := propLogic239 (CompactSpace TopologyByExample.MetricFan) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared02.fact46 Shared01.fact147 Shared02.fact3 Shared03.fact288 h1122
    exact h1121
private theorem fact511 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic42 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1125 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)))
    have h1120 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic269 (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared03.fact361 fact510 Shared03.fact335 fact511 h1125
    exact h1120
private theorem fact513 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact35 Shared01.fact141 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact514 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic156 _ _ _ Shared03.fact340 fact513 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact515 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact30 Shared01.fact135 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact516 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact343 fact515 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact517 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact36 Shared01.fact142 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact518 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact346 fact517 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact519 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact25 Shared03.fact307 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact520 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact341 fact519 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact521 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact56 Shared01.fact158 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact522 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact384 fact521 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact523 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact6 Shared03.fact294 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact524 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact337 fact523 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact525 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic53 _ _ _ Shared02.fact19 Shared03.fact327 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact526 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic156 _ _ _ Shared03.fact371 fact525 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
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
theorem witness35 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact73, fact74, fact75, fact76, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact77, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact94, fact95, fact96, fact97, fact98, fact101, fact100, fact102, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact77) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact100) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact106, fact107⟩, realises35⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact109, fact110, fact111, fact112, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact113, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact136, fact135, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact113) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact141, fact142⟩, realises39⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact144, fact145, fact146, fact147, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact148, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact171, fact170, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact148) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact171) (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact176, fact177⟩, realises40⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact178, fact179, fact180, fact181, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact182, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact182) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact209, fact210⟩, realises41⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨Shared00.fact280, fact211, Shared00.fact303, fact213, fact214, Shared00.fact304, Shared00.fact316, Shared00.fact318, Shared00.fact322, Shared00.fact307, Shared00.fact291, Shared00.fact305, Shared00.fact293, fact215, fact216, Shared00.fact274, Shared00.fact300, Shared00.fact313, Shared00.fact294, Shared00.fact295, Shared00.fact299, fact218, Shared00.fact281, fact217, Shared00.fact306, fact219, Shared00.fact292, Shared00.fact290, Shared00.fact289, Shared00.fact288, Shared00.fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true Shared00.fact280) (dec_true fact211) (dec_true Shared00.fact303) (dec_false fact213) (dec_false fact214) (dec_false Shared00.fact304) (dec_false Shared00.fact316) (dec_false Shared00.fact318) (dec_false Shared00.fact322) (dec_false Shared00.fact307) (dec_false Shared00.fact291) (dec_false Shared00.fact305) (dec_false Shared00.fact293) (dec_true fact215) (dec_false fact216) (dec_false Shared00.fact274) (dec_false Shared00.fact300) (dec_false Shared00.fact313) (dec_true Shared00.fact294) (dec_false Shared00.fact295) (dec_true Shared00.fact299) (dec_true fact218) (dec_true Shared00.fact281) (dec_true fact217) (dec_false Shared00.fact306) (dec_false fact219) (dec_false Shared00.fact292) (dec_false Shared00.fact290) (dec_false Shared00.fact289) (dec_false Shared00.fact288) (dec_false Shared00.fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared00.fact277, Shared00.fact312⟩, realises48⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact225, fact226, fact227, fact229, fact231, fact228, fact232, fact233, fact234, fact235, fact223, fact236, fact230, fact238, fact239, fact240, fact241, fact242, fact243, fact222, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_false fact228) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact223) (dec_false fact236) (dec_false fact230) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_true fact222) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact255, fact256⟩, realises84⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨Shared01.fact292, Shared01.fact291, fact257, fact258, fact259, Shared01.fact310, Shared01.fact315, Shared01.fact316, Shared01.fact318, Shared01.fact313, Shared01.fact301, Shared01.fact311, Shared01.fact302, fact260, fact261, Shared01.fact287, Shared01.fact305, Shared01.fact314, Shared01.fact309, fact263, fact262, Shared01.fact283, fact264, fact268, Shared01.fact312, Shared01.fact300, Shared01.fact303, Shared01.fact299, Shared01.fact293, Shared01.fact298, Shared01.fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true Shared01.fact292) (dec_true Shared01.fact291) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false Shared01.fact310) (dec_false Shared01.fact315) (dec_false Shared01.fact316) (dec_false Shared01.fact318) (dec_false Shared01.fact313) (dec_false Shared01.fact301) (dec_false Shared01.fact311) (dec_false Shared01.fact302) (dec_false fact260) (dec_true fact261) (dec_true Shared01.fact287) (dec_true Shared01.fact305) (dec_true Shared01.fact314) (dec_false Shared01.fact309) (dec_false fact263) (dec_true fact262) (dec_true Shared01.fact283) (dec_true fact264) (dec_false fact268) (dec_false Shared01.fact312) (dec_false Shared01.fact300) (dec_false Shared01.fact303) (dec_false Shared01.fact299) (dec_true Shared01.fact293) (dec_true Shared01.fact298) (dec_true Shared01.fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared01.fact290, Shared01.fact295⟩, realises95⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact271, fact272, fact273, fact274, fact277, fact276, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_false fact277) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact303, fact304⟩, realises158⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact306, fact307, fact308, fact309, fact312, fact311, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact334, fact333, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact312) (dec_false fact311) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_true fact334) (dec_true fact333) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact332, fact339⟩, realises178⟩
-- 0010000000000000001011110000000: product(discrete-naturals, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) := ⟨fact341, fact342, fact343, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact358, fact359, fact360, fact361, fact357, fact362, fact363, fact364, fact365, fact366, fact356, fact367, fact368, fact371, fact370, fact372, fact373, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((ℕ) × (ℕ → ℝ)) = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  Core.mk_realises 15990788 (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact357) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_true fact356) (dec_true fact367) (dec_false fact368) (dec_false fact371) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → ℝ)), inferInstance, ⟨fact354, fact355⟩, realises210⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact377, fact378, fact379, fact380, fact383, fact382, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact382) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact409, fact410⟩, realises217⟩
-- 0000000000001000010000000111111: sum(real-line, product(metric-fan, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(PreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), @OrderTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) := ⟨fact412, fact413, fact415, fact416, fact420, fact419, fact421, fact422, fact423, fact425, fact427, fact428, fact430, fact431, fact432, fact434, fact436, fact438, fact440, fact442, fact443, fact444, fact449, fact450, fact452, fact455, fact457, fact460, fact462, fact464, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  Core.mk_realises 2114064384 (dec_false fact412) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_false fact420) (dec_false fact419) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact425) (dec_false fact427) (dec_false fact428) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact434) (dec_false fact436) (dec_true fact438) (dec_false fact440) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact449) (dec_false fact450) (dec_false fact452) (dec_true fact455) (dec_true fact457) (dec_true fact460) (dec_true fact462) (dec_true fact464) (dec_true fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), inferInstance, ⟨fact469, fact471⟩, realises219⟩
-- 0000000000001000000100000111111: sum(real-line, sum(baire-space, metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(SigmaCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), @OrderTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact473, fact474, fact476, fact477, fact481, fact480, fact482, fact483, fact484, fact485, fact486, fact487, fact489, fact490, fact491, fact492, fact494, fact496, fact497, fact499, fact500, fact501, fact507, fact508, fact509, fact512, fact514, fact516, fact518, fact520, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  Core.mk_realises 2114457600 (dec_false fact473) (dec_false fact474) (dec_false fact476) (dec_false fact477) (dec_false fact481) (dec_false fact480) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact497) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_true fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), inferInstance, ⟨fact524, fact526⟩, realises223⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
