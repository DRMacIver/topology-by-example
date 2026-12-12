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
private noncomputable abbrev sp5 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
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
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h8 : Nonempty TopologyByExample.CombSpace := condition0
  have _h9 : Nonempty (ℕ → ℝ) := condition1
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact119 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic91 _ _ _ Shared03.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact136 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact131 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact137 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact134 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(DiscreteTopology (sp4)) :=
  propLogic93 _ _ _ Shared03.fact120 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact132 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact15 : ¬(ContractibleSpace (sp4)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact17 : ¬(CompactSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact262 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact278 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact286 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact129 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic107 _ _ _ Shared03.fact123 Shared03.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h48 : Nonempty TopologyByExample.CombSpace := condition0
  have _h49 : Nonempty (ℕ → ℝ) := condition1
  propLogic150 _ _ _ Shared03.fact119 Shared03.fact279 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic195 _ _ _ _ _ _ _ _ _ _ Shared03.fact135 Shared03.fact285 Shared03.fact127 Shared03.fact275 Shared03.fact109 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic121 _ _ _ Shared03.fact133 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : SecondCountableTopology (sp4) :=
  propLogic92 _ _ _ Shared03.fact106 Shared03.fact284 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic93 _ _ _ Shared03.fact121 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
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
  have h59 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact27 fact28 h64
  exact h59
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact271 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact270 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact269 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact33 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact289 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic92 _ _ _ Shared03.fact101 Shared03.fact264 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic92 _ _ _ Shared03.fact135 Shared03.fact285 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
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
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h86 : Nonempty (sp4) := condition36
  have _h87 : Nonempty Bool := condition37
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (sp4)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic93 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp4)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic93 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp4)) (Y := (Bool)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic93 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp4)) (Y := (Bool)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic93 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic93 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (Bool)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  propLogic93 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp4)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic93 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp4)) (Y := (Bool)))
private theorem fact51 : ¬(ContractibleSpace (sp1)) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact53 : ¬(CompactSpace (sp1)) :=
  propLogic93 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact54 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic93 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact55 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic93 _ _ _ fact19 («conditional_rule.sum-sigma-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (sp4)) (Y := (Bool)))
private theorem fact57 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic94 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h126 : Nonempty (sp4) := condition36
  have _h127 : Nonempty Bool := condition37
  propLogic150 _ _ _ fact4 Shared03.fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp4)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ fact35 Shared03.fact175 fact21 Shared03.fact144 fact24 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp4)) (Y := (Bool)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic109 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (sp4)) (Y := (Bool)))
private theorem fact63 : SecondCountableTopology (sp1) :=
  propLogic92 _ _ _ fact27 Shared03.fact174 («conditional_rule.sum-second-countable» (X := (sp4)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic93 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (sp4)) (Y := (Bool)))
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
  have h137 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact63 fact64 h142
  exact h137
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic93 _ _ _ fact30 («conditional_rule.sum-dim-at-most-one» (X := (sp4)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic93 _ _ _ fact31 («conditional_rule.sum-finite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic93 _ _ _ fact32 («conditional_rule.sum-countable-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic93 _ _ _ fact33 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp4)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic92 _ _ _ fact34 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (sp4)) (Y := (Bool)))
private theorem fact71 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic92 _ _ _ fact35 Shared03.fact175 («conditional_rule.sum-separable» (X := (sp4)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty (ℕ → Bool) := by
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  exact h156
private theorem fact73 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h157 : Nonempty (ℕ → Bool) := condition72
  have _h158 : Nonempty (ℕ → ℝ) := condition1
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h161 : Nonempty (ℕ → Bool) := condition72
  have _h162 : Nonempty (ℕ → ℝ) := condition1
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact75 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic93 _ _ _ Shared03.fact364 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact76 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact77 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact280 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact80 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact287 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact81 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact288 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact82 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact290 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic93 _ _ _ Shared03.fact414 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact84 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic93 _ _ _ Shared03.fact390 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact281 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact86 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact87 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact88 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact262 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact89 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact278 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact90 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact286 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic93 _ _ _ Shared02.fact431 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact92 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic107 _ _ _ Shared03.fact406 Shared03.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nontrivial (ℕ → ℝ) := by
  have h202 : Nontrivial (ℕ → ℝ) := inferInstance
  exact h202
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h201 : Nonempty (ℕ → Bool) := condition72
  have _h203 : Nontrivial (ℕ → ℝ) := condition93
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact441 Shared03.fact265 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact96 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared03.fact359 Shared03.fact266 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact98 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic121 _ _ _ Shared00.fact54 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact99 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic92 _ _ _ Shared03.fact416 Shared03.fact284 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact100 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact273 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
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
  have h213 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact99 fact100 h218
  exact h213
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact271 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact103 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact270 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact104 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact269 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact105 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact289 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact106 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic92 _ _ _ Shared03.fact356 Shared03.fact264 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact107 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic92 _ _ _ Shared03.fact366 Shared03.fact285 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nonempty (ℕ → ℕ) := by
  have h233 : Nonempty (ℕ → ℕ) := inferInstance
  exact h233
private theorem fact109 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h232 : Nonempty (ℕ → ℝ) := condition1
  have _h234 : Nonempty (ℕ → ℕ) := condition108
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h237 : Nonempty (ℕ → ℝ) := condition1
  have _h238 : Nonempty (ℕ → ℕ) := condition108
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact111 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact112 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact113 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact280 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact116 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact287 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact288 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact290 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact86 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact64 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact121 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact281 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact122 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact123 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact124 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact126 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared03.fact90 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact127 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic60 _ _ _ Shared03.fact275 Shared03.fact78 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ Shared03.fact276 Shared03.fact79 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h277 : Nontrivial (ℕ → ℝ) := condition93
  have _h278 : Nonempty (ℕ → ℕ) := condition108
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact265 Shared03.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic38 _ _ _ Shared03.fact266 Shared03.fact55 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact133 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic54 _ _ _ Shared03.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact134 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic60 _ _ _ Shared03.fact284 Shared03.fact61 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact273 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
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
  have h288 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact134 fact135 h293
  exact h288
private theorem fact137 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact271 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact270 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact269 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact140 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic43 _ _ _ Shared03.fact289 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact141 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic60 _ _ _ Shared03.fact264 Shared03.fact43 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact142 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic60 _ _ _ Shared03.fact285 Shared03.fact89 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition143 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := by
  have h308 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h308
  have h307 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  exact h307
private theorem fact144 : ¬(PreconnectedSpace (sp5)) :=
  have _h309 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h310 : Nonempty Bool := condition37
  propLogic110 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h313 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h314 : Nonempty Bool := condition37
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact146 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic93 _ _ _ fact75 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact147 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact148 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic93 _ _ _ fact77 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact149 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic93 _ _ _ fact79 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact151 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic93 _ _ _ fact80 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic93 _ _ _ fact81 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic93 _ _ _ fact82 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic93 _ _ _ fact83 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact155 : ¬(DiscreteTopology (sp5)) :=
  propLogic93 _ _ _ fact84 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact156 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic93 _ _ _ fact85 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact157 : ¬(ContractibleSpace (sp5)) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact158 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact159 : ¬(CompactSpace (sp5)) :=
  propLogic93 _ _ _ fact88 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact160 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic93 _ _ _ fact89 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact161 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic93 _ _ _ fact90 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic91 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact163 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic94 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h353 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition143
  have _h354 : Nonempty Bool := condition37
  propLogic150 _ _ _ fact75 Shared03.fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact165 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact166 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic33 _ _ _ fact96 Shared03.fact152 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact168 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic109 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact169 : SecondCountableTopology (sp5) :=
  propLogic92 _ _ _ fact99 Shared03.fact174 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic93 _ _ _ fact100 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h369 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h364 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact169 fact170 h369
  exact h364
private theorem fact172 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic93 _ _ _ fact102 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic93 _ _ _ fact103 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact174 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic93 _ _ _ fact104 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic93 _ _ _ fact105 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact176 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic92 _ _ _ fact106 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic92 _ _ _ fact107 Shared03.fact175 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact178 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h383 : Nonempty (ℕ → ℝ) := condition1
  have _h384 : Nonempty Bool := condition37
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h387 : Nonempty (ℕ → ℝ) := condition1
  have _h388 : Nonempty Bool := condition37
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact180 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared03.fact279 Shared03.fact166 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact182 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact280 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact185 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact287 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact186 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact288 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact187 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact290 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact283 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact189 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact272 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact281 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact191 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact192 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact193 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact262 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact194 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact278 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact195 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact286 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic45 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact197 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic66 _ _ _ Shared03.fact161 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h427 : Nontrivial (ℕ → ℝ) := condition93
  have _h428 : Nonempty Bool := condition37
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact265 Shared03.fact170 («conditional_rule.sum-connected-td-symmetry» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact200 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic38 _ _ _ Shared03.fact266 Shared03.fact152 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact199 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact202 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic54 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact203 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h439 : Nonempty Bool := condition37
  propLogic167 _ _ _ _ _ Shared03.fact265 Shared03.fact277 Shared03.fact143 Shared03.fact262 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact273 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact271 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact270 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact269 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic43 _ _ _ Shared03.fact289 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared03.fact264 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact210 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic60 _ _ _ Shared03.fact285 Shared03.fact175 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact211 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic75 _ _ Shared03.fact194 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact212 : T1Space (ℕ → ℝ) :=
  propLogic75 _ _ Shared02.fact251 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact213 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic2 _ _ _ fact212 Shared03.fact280 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact214 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic4 _ _ Shared03.fact274 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact215 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact216 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic264 _ _ _ _ Shared03.fact196 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact217 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact218 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic8 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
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
  have h467 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) Shared03.fact284 Shared03.fact273 h468
  exact h467
private theorem fact220 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ Shared02.fact291 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact221 : T1Space (sp0) :=
  propLogic92 _ _ _ Shared01.fact157 fact220 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact222 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic169 _ _ _ Shared01.fact152 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact223 : ¬(DiscreteTopology (sp0)) :=
  propLogic93 _ _ _ Shared01.fact144 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact224 : ¬(Subsingleton (sp0)) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact225 : ¬(PreconnectedSpace (sp0)) :=
  propLogic246 _ _ _ _ fact221 fact222 fact224 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp0)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact227 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic93 _ _ _ Shared01.fact159 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact295 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic2 _ _ _ fact221 fact228 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (sp0)))
private theorem fact230 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic91 _ _ _ Shared02.fact286 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact231 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact299 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact300 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact302 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact298 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact236 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact296 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact237 : ¬(ContractibleSpace (sp0)) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact238 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact239 : CompactSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact118 Shared02.fact269 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact240 : LocallyCompactSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact155 Shared02.fact290 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact241 : SigmaCompactSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact165 Shared02.fact293 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact242 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic93 _ _ _ Shared01.fact151 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic170 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact152 Shared02.fact285 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact245 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic209 _ _ _ _ _ _ _ Shared01.fact127 Shared02.fact281 Shared01.fact150 Shared01.fact144 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact247 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic121 _ _ _ Shared01.fact162 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact248 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic130 _ _ _ _ _ Shared01.fact118 Shared02.fact269 Shared02.fact284 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact249 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic91 _ _ _ Shared02.fact287 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact250 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact283 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact251 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact146 Shared02.fact278 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact252 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact139 Shared02.fact282 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact253 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact175 Shared02.fact301 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact254 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact130 Shared02.fact275 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact255 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic92 _ _ _ Shared01.fact164 Shared02.fact280 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact256 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic8 _ _ Shared02.fact279 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact257 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ Shared02.fact291 Shared02.fact295 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact258 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ Shared02.fact286 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact259 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact260 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic8 _ _ Shared02.fact265 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact261 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact260 Shared02.fact285 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact262 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact263 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic8 _ _ Shared02.fact288 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h555 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h555
private theorem fact265 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h556 : Nonempty TopologyByExample.RealProjectivePlane := condition264
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ fact263 fact265 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty ℝ := by
  have h560 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nonempty Unit := by
  have h562 : Nonempty Unit := inferInstance
  exact h562
private theorem fact269 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h561 : Nonempty ℝ := condition267
  have _h563 : Nonempty Unit := condition268
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h566 : Nonempty ℝ := condition267
  have _h567 : Nonempty Unit := condition268
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact271 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact211 Shared01.fact191 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact272 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact269 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact273 : T1Space (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared02.fact251 Shared01.fact200 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact237 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact275 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic2 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact276 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact235 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact277 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact239 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact278 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact243 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact227 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact280 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact198 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact281 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact222 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact282 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared02.fact224 Shared01.fact187 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact283 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact284 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact285 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic266 _ _ _ Shared03.fact184 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact286 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact208 Shared01.fact190 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact287 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact233 Shared01.fact199 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic162 _ _ _ Shared01.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact289 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic267 _ _ _ Shared01.fact189 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h608 : Nonempty ℝ := condition267
  have _h609 : Nonempty Unit := condition268
  propLogic171 _ _ _ _ _ Shared03.fact235 Shared01.fact201 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact292 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic26 _ _ _ Shared01.fact251 Shared01.fact182 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic268 _ _ _ Shared03.fact224 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact295 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) :=
  have _h620 : Nonempty Unit := condition268
  propLogic167 _ _ _ _ _ Shared03.fact195 Shared03.fact205 Shared01.fact178 Shared03.fact184 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (Unit)))
private theorem fact296 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact190 Shared01.fact177 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact297 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared02.fact219 Shared01.fact185 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact298 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared02.fact222 Shared01.fact186 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact299 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact191 Shared01.fact183 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact300 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared02.fact260 Shared01.fact202 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact187 Shared01.fact181 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact302 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic265 _ _ _ Shared03.fact230 Shared01.fact198 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty (ℝ ⊕ Unit) := by
  have h639 : Nonempty ℝ := condition267
  let : Nonempty ℝ := h639
  have h638 : Nonempty (ℝ ⊕ Unit) := inferInstance
  exact h638
private theorem fact304 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h637 : Nonempty (ℕ → ℕ) := condition108
  have _h640 : Nonempty (ℝ ⊕ Unit) := condition303
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact305 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h643 : Nonempty (ℕ → ℕ) := condition108
  have _h644 : Nonempty (ℝ ⊕ Unit) := condition303
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact306 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact307 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact308 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact67 fact273 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact309 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact274 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact310 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic2 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact311 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact276 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact312 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact277 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact313 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact278 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact86 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact315 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact64 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact316 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact281 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact317 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact77 fact282 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact318 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact319 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact320 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact321 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact322 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic93 _ _ _ Shared03.fact90 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic91 _ _ _ fact288 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact324 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic94 _ _ _ fact289 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h685 : Nonempty (ℕ → ℕ) := condition108
  have _h686 : Nonempty (ℝ ⊕ Unit) := condition303
  propLogic150 _ _ _ Shared03.fact82 fact271 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic33 _ _ _ Shared03.fact55 fact292 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact328 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact329 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic121 _ _ _ Shared03.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact330 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact43 fact301 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact331 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact68 fact296 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h701 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h696 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic269 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact330 fact331 fact327 fact321 h701
    exact h696
private theorem fact333 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact63 fact297 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact334 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact69 fact298 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact58 fact299 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact336 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact93 fact300 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact337 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ Shared03.fact89 fact302 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty ℕ := by
  have h714 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h714
  have h713 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h714
    exact (inferInstance))
  exact h713
private theorem fact339 : ¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h715 : Nonempty ℕ := condition338
  have _h716 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ _ _ Shared03.fact49 («conditional_rule.product-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h719 : Nonempty ℕ := condition338
  have _h720 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact341 : LocallyConnectedSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared02.fact421 Shared03.fact279 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact342 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic4 _ _ Shared03.fact263 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
private theorem fact343 : ¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic120 _ _ _ Shared03.fact48 fact342 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact344 : ¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic4 _ _ fact343 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ) × (ℕ → ℝ))))
private theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h731 : Nonempty ℕ := condition338
  have _h732 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact280 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact346 : ¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h735 : Nonempty ℕ := condition338
  have _h736 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact287 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact347 : ¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h739 : Nonempty ℕ := condition338
  have _h740 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact288 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact348 : ¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h743 : Nonempty ℕ := condition338
  have _h744 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact290 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact349 : ¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h747 : Nonempty ℕ := condition338
  have _h748 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact283 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact350 : ¬(DiscreteTopology ((ℕ) × (ℕ → ℝ))) :=
  have _h751 : Nonempty ℕ := condition338
  propLogic49 _ _ Shared03.fact272 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact351 : ¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h754 : Nonempty ℕ := condition338
  have _h755 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact281 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact352 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared03.fact42 Shared03.fact264 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact353 : TopologicalSpace.SeparableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared03.fact88 Shared03.fact285 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact354 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic254 _ _ _ _ _ Shared03.fact37 Shared03.fact266 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact355 : ¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h765 : Nonempty ℕ := condition338
  have _h766 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact278 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact356 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ))) :=
  propLogic270 _ _ _ _ _ _ fact352 fact353 fact354 fact341 fact355 (fun _ _ _ _ _ ↦ «conditional_rule.polish-cdh-cds-locally-connected-implies-locally-compact» (X := ((ℕ) × (ℕ → ℝ))))
private theorem fact357 : ¬(ContractibleSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic93 _ _ _ Shared00.fact80 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact358 : ¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ))) :=
  propLogic121 _ _ _ Shared03.fact70 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact359 : ¬(CompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h774 : Nonempty ℕ := condition338
  have _h775 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ _ _ Shared03.fact39 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact360 : ¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h778 : Nonempty ℕ := condition338
  have _h779 : Nonempty (ℕ → ℝ) := condition1
  propLogic91 _ _ _ Shared03.fact286 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact361 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic94 _ _ _ Shared03.fact275 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact362 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogic91 _ _ _ Shared03.fact276 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact363 : TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared00.fact96 Shared03.fact277 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact364 : TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared00.fact73 fact218 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact365 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared02.fact395 fact217 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact366 : ¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h792 : Nonempty ℕ := condition338
  have _h793 : Nonempty (ℕ → ℝ) := condition1
  propLogic121 _ _ _ Shared00.fact110 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact367 : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared03.fact60 Shared03.fact284 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact368 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) :=
  have _h799 : Nonempty ℕ := condition338
  have _h800 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact273 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := by
  have h802 : (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ) × (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ) × (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))
  have h795 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := propLogic11 (TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ) × (ℕ → ℝ))) fact367 fact368 h802
  exact h795
private theorem fact370 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h804 : Nonempty ℕ := condition338
  have _h805 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact271 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact371 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h808 : Nonempty ℕ := condition338
  have _h809 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact270 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact372 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h812 : Nonempty ℕ := condition338
  have _h813 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact269 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact373 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h816 : Nonempty ℕ := condition338
  have _h817 : Nonempty (ℕ → ℝ) := condition1
  propLogic109 _ _ _ Shared03.fact289 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition374 : Nonempty TopologyByExample.MetricFan := by
  have h822 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition375 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := by
  have h823 : Nonempty TopologyByExample.MetricFan := condition374
  let : Nonempty TopologyByExample.MetricFan := h823
  have h824 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h824
  have h821 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := inferInstance
  exact h821
private theorem fact376 : ¬(PreconnectedSpace (sp2)) :=
  have _h820 : Nonempty ℝ := condition267
  have _h825 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition375
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact377 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h828 : Nonempty ℝ := condition267
  have _h829 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition375
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact378 : ¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h833 : Nonempty TopologyByExample.MetricFan := condition374
  have _h834 : Nonempty (ℕ → Bool) := condition72
  propLogic91 _ _ _ Shared03.fact364 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact379 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic154 _ _ _ fact378 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact380 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact381 : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact189 Shared03.fact423 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact382 : T1Space (sp2) :=
  propLogic153 _ _ _ Shared02.fact251 fact381 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic152 _ _ _ Shared03.fact237 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact384 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic2 _ _ _ fact382 fact383 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact385 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic152 _ _ _ Shared03.fact235 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact386 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic152 _ _ _ Shared03.fact239 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic152 _ _ _ Shared03.fact243 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact388 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h855 : Nonempty TopologyByExample.MetricFan := condition374
  have _h856 : Nonempty (ℕ → Bool) := condition72
  propLogic91 _ _ _ Shared03.fact414 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact389 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic154 _ _ _ fact388 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact390 : ¬(DiscreteTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h861 : Nonempty (ℕ → Bool) := condition72
  propLogic49 _ _ Shared02.fact185 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact391 : ¬(DiscreteTopology (sp2)) :=
  propLogic154 _ _ _ fact390 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact392 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic152 _ _ _ Shared03.fact222 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact393 : TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  have _h868 : Nonempty TopologyByExample.MetricFan := condition374
  have _h869 : Nonempty (ℕ → Bool) := condition72
  propLogic271 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact169 Shared02.fact200 Shared03.fact397 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact394 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic153 _ _ _ Shared02.fact224 fact393 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact395 : ¬(ContractibleSpace (sp2)) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact396 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact397 : ¬(CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h878 : Nonempty TopologyByExample.MetricFan := condition374
  have _h879 : Nonempty (ℕ → Bool) := condition72
  propLogic93 _ _ _ Shared02.fact172 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact398 : ¬(CompactSpace (sp2)) :=
  propLogic154 _ _ _ fact397 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact399 : ¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h884 : Nonempty TopologyByExample.MetricFan := condition374
  have _h885 : Nonempty (ℕ → Bool) := condition72
  propLogic121 _ _ _ Shared02.fact166 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact400 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic154 _ _ _ fact399 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact401 : SigmaCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact205 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact402 : SigmaCompactSpace (sp2) :=
  propLogic153 _ _ _ Shared03.fact233 fact401 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact403 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic107 _ _ _ Shared02.fact198 Shared02.fact431 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact404 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic154 _ _ _ fact403 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic91 _ _ _ Shared03.fact406 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact406 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic205 _ _ _ Shared03.fact206 fact405 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h901 : Nonempty ℝ := condition267
  have _h902 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := condition375
  propLogic237 _ _ _ Shared03.fact211 fact378 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact409 : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact187 Shared03.fact416 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact410 : SecondCountableTopology (sp2) :=
  propLogic153 _ _ _ Shared03.fact216 fact409 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact411 : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact177 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact412 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact175 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact413 : T2Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact188 Shared02.fact427 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact414 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic55 _ _ _ _ _ fact401 fact409 fact413 fact399 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact415 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic41 _ _ _ fact412 fact414 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact416 : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogic88 _ _ _ fact411 fact415 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact417 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic154 _ _ _ fact416 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact418 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic88 _ _ _ fact410 fact417 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact419 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact420 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h930 : Nonempty TopologyByExample.MetricFan := condition374
  have _h931 : Nonempty (ℕ → Bool) := condition72
  propLogic109 _ _ _ Shared00.fact54 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact421 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic166 _ _ _ fact420 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h936 : (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h1
      let : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h2
      let : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder)
    have h935 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := propLogic50 (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) fact411 fact409 fact381 h936
    exact h935
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h937 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)))
    have h934 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic263 (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) (CompactSpace ℝ) (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact237 fact422 Shared03.fact184 fact397 h937
    exact h934
private theorem fact424 : TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic50 _ _ _ _ fact411 fact409 fact381 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact425 : TopologyByExample.EmbeddableInRealLine (sp2) :=
  propLogic153 _ _ _ Shared03.fact190 fact424 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact426 : LindelofSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic272 _ _ _ _ _ Shared02.fact195 Shared03.fact354 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact427 : TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ fact426 fact411 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact428 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic153 _ _ _ Shared02.fact219 fact427 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact429 : TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic8 _ _ fact427 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact430 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic153 _ _ _ Shared02.fact222 fact429 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact431 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact180 Shared03.fact386 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact432 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic153 _ _ _ Shared03.fact191 fact431 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact433 : NormalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic273 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact183 Shared02.fact182 Shared03.fact354 Shared00.fact49 Shared03.fact416 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact434 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic26 _ _ _ fact433 fact429 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact435 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic153 _ _ _ Shared02.fact260 fact434 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact436 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic153 _ _ _ Shared03.fact187 fact412 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact437 : TopologicalSpace.SeparableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared02.fact204 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact438 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic153 _ _ _ Shared03.fact230 fact437 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition439 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := by
  have h971 : Nonempty (ℕ → ℕ) := condition108
  let : Nonempty (ℕ → ℕ) := h971
  have h970 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := inferInstance
  exact h970
private theorem fact440 : ¬(PreconnectedSpace (sp3)) :=
  have _h969 : Nonempty ℝ := condition267
  have _h972 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition439
  propLogic110 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact441 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h975 : Nonempty ℝ := condition267
  have _h976 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition439
  propLogic110 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact442 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared03.fact82 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic154 _ _ _ fact442 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact444 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic5 _ _ fact440 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact445 : T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact67 Shared02.fact189 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : T1Space (sp3) :=
  propLogic153 _ _ _ Shared02.fact251 fact445 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact237 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic2 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact449 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact235 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact450 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact239 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact451 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact243 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact452 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact227 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact453 : ¬(DiscreteTopology (sp3)) :=
  propLogic152 _ _ _ Shared03.fact198 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact454 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact222 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact455 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact77 Shared02.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic153 _ _ _ Shared02.fact224 fact455 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact457 : ¬(ContractibleSpace (sp3)) :=
  propLogic5 _ _ fact441 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact458 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact459 : ¬(CompactSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact184 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact460 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact461 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic154 _ _ _ fact460 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact462 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared03.fact90 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic154 _ _ _ fact462 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact464 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic152 _ _ _ Shared03.fact220 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact465 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic66 _ _ _ Shared02.fact194 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact466 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic155 _ _ _ fact465 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact467 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h1029 : Nonempty ℝ := condition267
  have _h1030 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := condition439
  propLogic237 _ _ _ Shared03.fact211 fact442 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact468 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact467 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact469 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact61 Shared02.fact187 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact470 : SecondCountableTopology (sp3) :=
  propLogic153 _ _ _ Shared03.fact216 fact469 («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact471 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic24 _ _ Shared02.fact168 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact472 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic45 _ _ _ fact471 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact473 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic154 _ _ _ fact472 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact474 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic88 _ _ _ fact470 fact473 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact475 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact468 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact476 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic157 _ _ _ Shared03.fact224 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1052 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)))
    have h1051 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := propLogic235 (CompactSpace TopologyByExample.MetricFan) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared03.fact80 Shared02.fact196 Shared03.fact40 Shared02.fact172 h1052
    exact h1051
private theorem fact478 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic43 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1055 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)))
    have h1050 : ∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder := propLogic263 (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared02.fact237 fact477 Shared03.fact184 fact478 h1055
    exact h1050
private theorem fact480 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact68 Shared02.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact481 : TopologyByExample.EmbeddableInRealLine (sp3) :=
  propLogic153 _ _ _ Shared03.fact190 fact480 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact482 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact63 Shared02.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact483 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic153 _ _ _ Shared02.fact219 fact482 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact484 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact69 Shared02.fact191 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact485 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic153 _ _ _ Shared02.fact222 fact484 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact486 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact58 Shared02.fact180 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact487 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic153 _ _ _ Shared03.fact191 fact486 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact488 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact93 Shared02.fact210 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact489 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic153 _ _ _ Shared02.fact260 fact488 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact490 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact43 Shared02.fact175 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact491 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic153 _ _ _ Shared03.fact187 fact490 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact492 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ Shared03.fact89 Shared02.fact204 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact493 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic153 _ _ _ Shared03.fact230 fact492 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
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
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨Shared03.fact265, fact211, Shared03.fact279, fact213, fact214, Shared03.fact280, Shared03.fact287, Shared03.fact288, Shared03.fact290, Shared03.fact283, Shared03.fact272, Shared03.fact281, Shared03.fact274, fact215, fact216, Shared03.fact262, Shared03.fact278, Shared03.fact286, Shared03.fact275, Shared03.fact276, Shared03.fact277, fact218, Shared03.fact266, fact217, Shared03.fact282, fact219, Shared03.fact273, Shared03.fact271, Shared03.fact270, Shared03.fact269, Shared03.fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true Shared03.fact265) (dec_true fact211) (dec_true Shared03.fact279) (dec_false fact213) (dec_false fact214) (dec_false Shared03.fact280) (dec_false Shared03.fact287) (dec_false Shared03.fact288) (dec_false Shared03.fact290) (dec_false Shared03.fact283) (dec_false Shared03.fact272) (dec_false Shared03.fact281) (dec_false Shared03.fact274) (dec_true fact215) (dec_false fact216) (dec_false Shared03.fact262) (dec_false Shared03.fact278) (dec_false Shared03.fact286) (dec_true Shared03.fact275) (dec_false Shared03.fact276) (dec_true Shared03.fact277) (dec_true fact218) (dec_true Shared03.fact266) (dec_true fact217) (dec_false Shared03.fact282) (dec_false fact219) (dec_false Shared03.fact273) (dec_false Shared03.fact271) (dec_false Shared03.fact270) (dec_false Shared03.fact269) (dec_false Shared03.fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared03.fact264, Shared03.fact285⟩, realises48⟩
-- 0000000000000001110100000000111: sum(one-point-compactification(discrete-naturals), real-projective-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane))) := ⟨fact225, fact226, fact227, fact229, fact231, fact228, fact232, fact233, fact234, fact235, fact223, fact236, fact230, fact237, fact238, fact239, fact240, fact241, fact242, fact222, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)) = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  Core.mk_realises 1879801856 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_false fact228) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact223) (dec_false fact236) (dec_false fact230) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_true fact241) (dec_false fact242) (dec_true fact222) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879801856 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.RealProjectivePlane)), inferInstance, ⟨fact254, fact255⟩, realises84⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨Shared02.fact277, Shared02.fact276, fact256, fact257, fact258, Shared02.fact295, Shared02.fact299, Shared02.fact300, Shared02.fact302, Shared02.fact298, Shared02.fact285, Shared02.fact296, Shared02.fact286, fact259, Shared02.fact288, Shared02.fact269, Shared02.fact290, Shared02.fact293, Shared02.fact294, fact261, fact260, Shared02.fact265, fact262, fact266, Shared02.fact297, Shared02.fact284, Shared02.fact287, Shared02.fact283, Shared02.fact278, Shared02.fact282, Shared02.fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true Shared02.fact277) (dec_true Shared02.fact276) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false Shared02.fact295) (dec_false Shared02.fact299) (dec_false Shared02.fact300) (dec_false Shared02.fact302) (dec_false Shared02.fact298) (dec_false Shared02.fact285) (dec_false Shared02.fact296) (dec_false Shared02.fact286) (dec_false fact259) (dec_true Shared02.fact288) (dec_true Shared02.fact269) (dec_true Shared02.fact290) (dec_true Shared02.fact293) (dec_false Shared02.fact294) (dec_false fact261) (dec_true fact260) (dec_true Shared02.fact265) (dec_true fact262) (dec_false fact266) (dec_false Shared02.fact297) (dec_false Shared02.fact284) (dec_false Shared02.fact287) (dec_false Shared02.fact283) (dec_true Shared02.fact278) (dec_true Shared02.fact282) (dec_true Shared02.fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared02.fact275, Shared02.fact280⟩, realises95⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact269, fact270, fact271, fact272, fact275, fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact275) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact301, fact302⟩, realises158⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact304, fact305, fact306, fact307, fact310, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact332, fact331, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact309) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact332) (dec_true fact331) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact330, fact337⟩, realises178⟩
-- 0010000000000000001011110000000: product(discrete-naturals, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) := ⟨fact339, fact340, fact341, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact356, fact357, fact358, fact359, fact355, fact360, fact361, fact362, fact363, fact364, fact354, fact365, fact366, fact369, fact368, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((ℕ) × (ℕ → ℝ)) = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  Core.mk_realises 15990788 (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact355) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_true fact354) (dec_true fact365) (dec_false fact366) (dec_false fact369) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → ℝ)), inferInstance, ⟨fact352, fact353⟩, realises210⟩
-- 0000000000001000010000000111111: sum(real-line, product(metric-fan, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(PreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), @OrderTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) := ⟨fact376, fact377, fact379, fact380, fact384, fact383, fact385, fact386, fact387, fact389, fact391, fact392, fact394, fact395, fact396, fact398, fact400, fact402, fact404, fact406, fact407, fact408, fact418, fact419, fact421, fact423, fact425, fact428, fact430, fact432, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  Core.mk_realises 2114064384 (dec_false fact376) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact384) (dec_false fact383) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact398) (dec_false fact400) (dec_true fact402) (dec_false fact404) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact418) (dec_false fact419) (dec_false fact421) (dec_true fact423) (dec_true fact425) (dec_true fact428) (dec_true fact430) (dec_true fact432) (dec_true fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), inferInstance, ⟨fact436, fact438⟩, realises219⟩
-- 0000000000001000000100000111111: sum(real-line, sum(baire-space, metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(SigmaCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), @OrderTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact440, fact441, fact443, fact444, fact448, fact447, fact449, fact450, fact451, fact452, fact453, fact454, fact456, fact457, fact458, fact459, fact461, fact463, fact464, fact466, fact467, fact468, fact474, fact475, fact476, fact479, fact481, fact483, fact485, fact487, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  Core.mk_realises 2114457600 (dec_false fact440) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact448) (dec_false fact447) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact464) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact479) (dec_true fact481) (dec_true fact483) (dec_true fact485) (dec_true fact487) (dec_true fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), inferInstance, ⟨fact491, fact493⟩, realises223⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
