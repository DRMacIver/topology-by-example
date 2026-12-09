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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
private noncomputable abbrev sp1 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp2 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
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
private theorem fact2 : ¬(PreconnectedSpace (sp1)) :=
  have _h3 : Nonempty TopologyByExample.CombSpace := condition0
  have _h5 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h8 : Nonempty TopologyByExample.CombSpace := condition0
  have _h9 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic101 _ _ _ Shared02.fact265 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(DiscreteTopology (sp1)) :=
  propLogic99 _ _ _ Shared01.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact15 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact17 : ¬(CompactSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact237 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact281 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared01.fact34 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic100 _ _ _ Shared01.fact28 Shared02.fact267 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h48 : Nonempty TopologyByExample.CombSpace := condition0
  have _h49 : Nonempty (ℕ → ℝ) := condition1
  propLogic125 _ _ _ Shared01.fact24 Shared02.fact274 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ Shared01.fact40 Shared02.fact280 Shared01.fact33 Shared02.fact266 Shared01.fact16 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic117 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : SecondCountableTopology (sp1) :=
  propLogic98 _ _ _ Shared01.fact14 Shared02.fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ Shared01.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h64 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h59 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact27 fact28 h64
  exact h59
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact259 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact258 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact33 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic101 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact7 Shared02.fact240 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic98 _ _ _ Shared01.fact40 Shared02.fact280 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty (sp1) := by
  have h79 : Nonempty TopologyByExample.CombSpace := condition0
  let : Nonempty TopologyByExample.CombSpace := h79
  have h78 : Nonempty (sp1) := inferInstance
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
  have _h80 : Nonempty (sp1) := condition36
  have _h83 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h86 : Nonempty (sp1) := condition36
  have _h87 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic99 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic99 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp1)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic99 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact45 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic99 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact46 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic99 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (Bool)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact11 («conditional_rule.sum-zero-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic99 _ _ _ fact12 («conditional_rule.sum-scattered» (X := (sp1)) (Y := (Bool)))
private theorem fact49 : ¬(DiscreteTopology (sp0)) :=
  propLogic99 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (Bool)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic99 _ _ _ fact14 («conditional_rule.sum-punctiform» (X := (sp1)) (Y := (Bool)))
private theorem fact51 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact52 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact53 : ¬(CompactSpace (sp0)) :=
  propLogic99 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact54 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact55 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic99 _ _ _ fact19 («conditional_rule.sum-sigma-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact57 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic102 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h126 : Nonempty (sp1) := condition36
  have _h127 : Nonempty Bool := condition37
  propLogic125 _ _ _ fact4 Shared03.fact96 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp1)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic163 _ _ _ _ _ _ _ _ _ _ fact35 Shared03.fact103 fact21 Shared03.fact70 fact24 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (Bool)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact63 : SecondCountableTopology (sp0) :=
  propLogic98 _ _ _ fact27 Shared03.fact102 («conditional_rule.sum-second-countable» (X := (sp1)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic99 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (sp1)) (Y := (Bool)))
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
  have h137 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact63 fact64 h142
  exact h137
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic99 _ _ _ fact30 («conditional_rule.sum-dim-at-most-one» (X := (sp1)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact31 («conditional_rule.sum-finite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact32 («conditional_rule.sum-countable-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ fact33 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic98 _ _ _ fact34 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (sp1)) (Y := (Bool)))
private theorem fact71 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic98 _ _ _ fact35 Shared03.fact103 («conditional_rule.sum-separable» (X := (sp1)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty (ℕ → Bool) := by
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  exact h156
private theorem fact73 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h157 : Nonempty (ℕ → Bool) := condition72
  have _h158 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h161 : Nonempty (ℕ → Bool) := condition72
  have _h162 : Nonempty (ℕ → ℝ) := condition1
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact75 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact76 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact77 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact265 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact276 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact80 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact284 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact81 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact286 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact82 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact289 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact84 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact277 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact86 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact87 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact88 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact237 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact89 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact90 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact281 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact91 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact92 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic100 _ _ _ Shared02.fact30 Shared02.fact267 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h201 : Nonempty (ℕ → Bool) := condition72
  have _h202 : Nonempty (ℕ → ℝ) := condition1
  propLogic125 _ _ _ Shared02.fact44 Shared02.fact274 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact95 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic10 _ _ _ Shared02.fact32 Shared02.fact245 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact97 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic117 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact98 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic98 _ _ _ Shared02.fact20 Shared02.fact251 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact99 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h217 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h212 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact98 fact99 h217
  exact h212
private theorem fact101 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact259 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact102 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact103 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact104 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic101 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact105 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic98 _ _ _ Shared02.fact3 Shared02.fact240 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact106 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic98 _ _ _ Shared02.fact58 Shared02.fact280 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty (ℕ → ℕ) := by
  have h232 : Nonempty (ℕ → ℕ) := inferInstance
  exact h232
private theorem fact108 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h231 : Nonempty (ℕ → ℝ) := condition1
  have _h233 : Nonempty (ℕ → ℕ) := condition107
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact109 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h236 : Nonempty (ℕ → ℝ) := condition1
  have _h237 : Nonempty (ℕ → ℕ) := condition107
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact110 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact112 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact265 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact113 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact276 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact115 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact284 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact116 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact286 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact117 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact289 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact119 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact30 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact120 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact277 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact121 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact122 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact123 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact124 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact125 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact126 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic56 _ _ _ Shared02.fact266 Shared00.fact22 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact127 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ Shared02.fact267 Shared00.fact45 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact128 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h276 : Nonempty (ℕ → ℝ) := condition1
  have _h277 : Nonempty (ℕ → ℕ) := condition107
  propLogic207 _ _ _ Shared02.fact274 Shared00.fact48 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact130 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic34 _ _ _ Shared02.fact245 Shared00.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact132 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact133 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic56 _ _ _ Shared02.fact251 Shared00.fact27 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact134 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h292 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h287 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact133 fact134 h292
  exact h287
private theorem fact136 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact259 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact137 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact138 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact139 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic56 _ _ _ Shared02.fact240 Shared00.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact141 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic56 _ _ _ Shared02.fact280 Shared00.fact19 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition142 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := by
  have h307 : Nonempty (ℕ → Bool) := condition72
  let : Nonempty (ℕ → Bool) := h307
  have h306 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  exact h306
private theorem fact143 : ¬(PreconnectedSpace (sp2)) :=
  have _h308 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition142
  have _h309 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h312 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition142
  have _h313 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact145 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic99 _ _ _ fact75 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact146 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact147 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic99 _ _ _ fact77 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact148 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic99 _ _ _ fact79 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact150 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic99 _ _ _ fact80 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact151 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic99 _ _ _ fact81 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic99 _ _ _ fact82 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic99 _ _ _ fact83 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact154 : ¬(DiscreteTopology (sp2)) :=
  propLogic99 _ _ _ fact84 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic99 _ _ _ fact85 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact156 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact157 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact158 : ¬(CompactSpace (sp2)) :=
  propLogic99 _ _ _ fact88 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact159 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ fact89 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact160 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic99 _ _ _ fact90 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact162 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic102 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h352 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition142
  have _h353 : Nonempty Bool := condition37
  propLogic125 _ _ _ fact75 Shared03.fact96 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic10 _ _ _ fact95 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact167 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic119 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact168 : SecondCountableTopology (sp2) :=
  propLogic98 _ _ _ fact98 Shared03.fact102 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic99 _ _ _ fact99 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h368 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h363 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact168 fact169 h368
  exact h363
private theorem fact171 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic99 _ _ _ fact101 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic99 _ _ _ fact102 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic99 _ _ _ fact103 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact174 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic99 _ _ _ fact104 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact175 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic98 _ _ _ fact105 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact176 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ fact106 Shared03.fact103 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact177 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h382 : Nonempty (ℕ → ℝ) := condition1
  have _h383 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h386 : Nonempty (ℕ → ℝ) := condition1
  have _h387 : Nonempty Bool := condition37
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact179 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact274 Shared03.fact96 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact181 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact265 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact276 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact184 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact284 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact185 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact286 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact186 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact289 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact279 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact188 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact263 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact277 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact190 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact178 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact191 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact192 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact237 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact193 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact194 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact281 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic33 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact196 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic57 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h426 : Nonempty (ℕ → ℝ) := condition1
  have _h427 : Nonempty Bool := condition37
  propLogic144 _ _ _ _ _ Shared02.fact284 Shared03.fact98 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact199 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic34 _ _ _ Shared02.fact245 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact201 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic51 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact202 : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact251 Shared03.fact102 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h442 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) := by
    clear * -
    let X : Type _ := (ℕ → ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
  have h437 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) fact202 fact203 h442
  exact h437
private theorem fact205 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact259 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact240 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact210 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact280 Shared03.fact103 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact211 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic69 _ _ Shared03.fact199 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact212 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic69 _ _ Shared03.fact198 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact213 : T1Space (ℕ → ℝ) :=
  propLogic69 _ _ Shared03.fact221 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic0 _ _ _ fact213 Shared02.fact276 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact215 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic5 _ _ Shared02.fact265 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact216 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact217 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic237 _ _ _ _ Shared03.fact200 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact218 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ Shared03.fact197 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact219 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact220 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h472 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h471 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) Shared02.fact251 Shared02.fact264 h472
  exact h471
private theorem fact222 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared02.fact317 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact223 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic103 _ _ _ Shared02.fact315 Shared02.fact310 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact224 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ Shared02.fact311 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact225 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact226 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ Shared02.fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact227 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic25 _ _ _ fact226 Shared02.fact310 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact228 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact229 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ Shared02.fact313 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h487 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h487
private theorem fact231 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h488 : Nonempty TopologyByExample.RealProjectivePlane := condition230
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic54 _ _ _ fact229 fact231 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty Circle := by
  have h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h494 : Nonempty Circle := condition233
  let : Nonempty Circle := h494
  have h492 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition235 : Nonempty ℝ := by
  have h496 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h496
private theorem fact236 : ¬(PreconnectedSpace (sp3)) :=
  have _h495 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition234
  have _h497 : Nonempty ℝ := condition235
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h500 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition234
  have _h501 : Nonempty ℝ := condition235
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact238 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact363 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact239 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact240 : T1Space (sp3) :=
  propLogic98 _ _ _ Shared02.fact368 Shared03.fact221 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact225 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact242 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic0 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact223 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact244 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact244 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact247 : ¬(DiscreteTopology (sp3)) :=
  propLogic101 _ _ _ Shared03.fact203 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact248 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact211 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact249 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic98 _ _ _ Shared02.fact353 Shared03.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact250 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact251 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact252 : ¬(CompactSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact233 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact253 : LocallyCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact362 Shared03.fact241 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact254 : SigmaCompactSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact367 Shared03.fact215 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact255 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic101 _ _ _ Shared03.fact209 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic100 _ _ _ Shared02.fact360 Shared03.fact204 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact257 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h542 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := condition234
  have _h543 : Nonempty ℝ := condition235
  propLogic125 _ _ _ Shared02.fact363 Shared03.fact207 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact258 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact259 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic10 _ _ _ Shared02.fact336 fact259 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic119 _ _ _ Shared03.fact243 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact263 : SecondCountableTopology (sp3) :=
  propLogic98 _ _ _ Shared02.fact364 Shared03.fact229 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact264 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic99 _ _ _ Shared02.fact351 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h558 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h553 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact263 fact264 h558
  exact h553
private theorem fact266 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact349 Shared03.fact188 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact267 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact352 Shared03.fact191 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact268 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact348 Shared03.fact186 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact269 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact372 Shared03.fact231 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact270 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact334 Shared03.fact182 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact271 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic98 _ _ _ Shared02.fact366 Shared03.fact217 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty Unit := by
  have h573 : Nonempty Unit := inferInstance
  exact h573
private theorem fact273 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h572 : Nonempty ℝ := condition235
  have _h574 : Nonempty Unit := condition272
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h577 : Nonempty ℝ := condition235
  have _h578 : Nonempty Unit := condition272
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact275 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact207 Shared03.fact131 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact276 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact277 : T1Space (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact221 Shared03.fact139 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact278 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic0 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact281 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact227 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact282 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact244 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact284 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact203 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact285 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact211 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact286 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact193 Shared03.fact127 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact287 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact288 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact289 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic239 _ _ _ Shared03.fact233 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact290 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact241 Shared03.fact130 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact291 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact215 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic139 _ _ _ Shared03.fact132 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact293 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic240 _ _ _ Shared03.fact129 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact294 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h619 : Nonempty ℝ := condition235
  have _h620 : Nonempty Unit := condition272
  propLogic144 _ _ _ _ _ Shared03.fact223 Shared03.fact140 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact295 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact296 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic31 _ _ _ fact259 Shared03.fact122 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact297 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic241 _ _ _ Shared03.fact243 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact299 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) := TopologyByExample.PolishSpaces.realLinePlusPoint_not_linearlyOrderable
private theorem fact300 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact185 Shared03.fact113 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact301 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact188 Shared03.fact124 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact302 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact191 Shared03.fact126 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact303 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact186 Shared03.fact123 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact304 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact231 Shared03.fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact182 Shared03.fact117 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact306 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic238 _ _ _ Shared03.fact217 Shared03.fact136 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition307 : Nonempty (ℝ ⊕ Unit) := by
  have h647 : Nonempty ℝ := condition235
  let : Nonempty ℝ := h647
  have h646 : Nonempty (ℝ ⊕ Unit) := inferInstance
  exact h646
private theorem fact308 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h645 : Nonempty (ℕ → ℕ) := condition107
  have _h648 : Nonempty (ℝ ⊕ Unit) := condition307
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact309 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h651 : Nonempty (ℕ → ℕ) := condition107
  have _h652 : Nonempty (ℝ ⊕ Unit) := condition307
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact310 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact311 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact312 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact33 fact277 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact278 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact314 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic0 _ _ _ fact312 fact313 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact315 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact280 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact316 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact281 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact317 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact282 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact318 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact319 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact30 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact320 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact285 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact321 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact44 fact286 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact322 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact309 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact323 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic5 _ _ fact308 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact324 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact325 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact326 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact327 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic101 _ _ _ fact292 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact328 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic102 _ _ _ fact293 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact329 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h693 : Nonempty (ℕ → ℕ) := condition107
  have _h694 : Nonempty (ℝ ⊕ Unit) := condition307
  propLogic125 _ _ _ Shared00.fact48 fact275 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact331 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic10 _ _ _ Shared00.fact24 fact296 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact332 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact333 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic117 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact334 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact6 fact305 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact335 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact34 fact300 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h709 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h704 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic213 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact334 fact335 fact331 fact325 h709
    exact h704
private theorem fact337 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact29 fact301 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact338 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact35 fact302 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact339 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact25 fact303 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact340 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact57 fact304 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact341 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic98 _ _ _ Shared00.fact19 fact306 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact342 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic192 _ _ _ Shared03.fact220 Shared03.fact211 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact343 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact344 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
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
theorem witness35 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact73, fact74, fact75, fact76, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact77, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact100, fact99, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact77) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact105, fact106⟩, realises35⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact108, fact109, fact110, fact111, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact112, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact135, fact134, fact136, fact137, fact138, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact112) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact140, fact141⟩, realises39⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact143, fact144, fact145, fact146, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact147, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact170, fact169, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact147) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact170) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact175, fact176⟩, realises40⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact177, fact178, fact179, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact181, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact204, fact203, fact205, fact206, fact207, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact181) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact204) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact209, fact210⟩, realises41⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨fact211, fact212, Shared02.fact274, fact214, fact215, Shared02.fact276, Shared02.fact284, Shared02.fact286, Shared02.fact289, Shared02.fact279, Shared02.fact263, Shared02.fact277, Shared02.fact265, fact216, fact217, Shared02.fact237, Shared02.fact269, Shared02.fact281, Shared02.fact266, Shared02.fact267, fact218, fact220, Shared02.fact245, fact219, Shared02.fact278, fact221, Shared02.fact264, Shared02.fact259, Shared02.fact258, Shared02.fact253, Shared02.fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true fact211) (dec_true fact212) (dec_true Shared02.fact274) (dec_false fact214) (dec_false fact215) (dec_false Shared02.fact276) (dec_false Shared02.fact284) (dec_false Shared02.fact286) (dec_false Shared02.fact289) (dec_false Shared02.fact279) (dec_false Shared02.fact263) (dec_false Shared02.fact277) (dec_false Shared02.fact265) (dec_true fact216) (dec_false fact217) (dec_false Shared02.fact237) (dec_false Shared02.fact269) (dec_false Shared02.fact281) (dec_true Shared02.fact266) (dec_false Shared02.fact267) (dec_true fact218) (dec_true fact220) (dec_true Shared02.fact245) (dec_true fact219) (dec_false Shared02.fact278) (dec_false fact221) (dec_false Shared02.fact264) (dec_false Shared02.fact259) (dec_false Shared02.fact258) (dec_false Shared02.fact253) (dec_false Shared02.fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared02.fact240, Shared02.fact280⟩, realises48⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨Shared02.fact303, Shared02.fact302, fact222, fact223, fact224, Shared02.fact326, Shared02.fact321, Shared02.fact327, Shared02.fact329, Shared02.fact324, Shared02.fact310, Shared02.fact322, Shared02.fact311, fact225, Shared02.fact313, Shared02.fact293, Shared02.fact316, Shared02.fact319, Shared02.fact320, fact227, fact226, Shared02.fact290, fact228, fact232, Shared02.fact323, Shared02.fact314, Shared02.fact312, Shared02.fact308, Shared02.fact304, Shared02.fact307, Shared02.fact328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true Shared02.fact303) (dec_true Shared02.fact302) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false Shared02.fact326) (dec_false Shared02.fact321) (dec_false Shared02.fact327) (dec_false Shared02.fact329) (dec_false Shared02.fact324) (dec_false Shared02.fact310) (dec_false Shared02.fact322) (dec_false Shared02.fact311) (dec_false fact225) (dec_true Shared02.fact313) (dec_true Shared02.fact293) (dec_true Shared02.fact316) (dec_true Shared02.fact319) (dec_false Shared02.fact320) (dec_false fact227) (dec_true fact226) (dec_true Shared02.fact290) (dec_true fact228) (dec_false fact232) (dec_false Shared02.fact323) (dec_false Shared02.fact314) (dec_false Shared02.fact312) (dec_false Shared02.fact308) (dec_true Shared02.fact304) (dec_true Shared02.fact307) (dec_true Shared02.fact328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared02.fact299, Shared02.fact325⟩, realises95⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact236, fact237, fact238, fact239, fact242, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact265, fact264, fact266, fact267, fact268, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact241) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact265) (dec_false fact264) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact270, fact271⟩, realises143⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact273, fact274, fact275, fact276, fact279, fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact279) (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact305, fact306⟩, realises158⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact308, fact309, fact310, fact311, fact314, fact313, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact336, fact335, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact314) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_true fact336) (dec_true fact335) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact334, fact341⟩, realises178⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact199, Shared03.fact198, Shared03.fact207, fact342, fact343, Shared03.fact225, Shared03.fact223, Shared03.fact227, Shared03.fact235, Shared03.fact244, Shared03.fact203, Shared03.fact211, Shared03.fact193, fact344, Shared03.fact200, Shared03.fact233, Shared03.fact241, Shared03.fact215, Shared03.fact209, Shared03.fact204, Shared03.fact197, Shared03.fact196, fact259, Shared03.fact195, Shared03.fact243, Shared03.fact219, Shared03.fact185, Shared03.fact188, Shared03.fact191, Shared03.fact186, Shared03.fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact199) (dec_true Shared03.fact198) (dec_true Shared03.fact207) (dec_false fact342) (dec_false fact343) (dec_false Shared03.fact225) (dec_false Shared03.fact223) (dec_false Shared03.fact227) (dec_false Shared03.fact235) (dec_false Shared03.fact244) (dec_false Shared03.fact203) (dec_false Shared03.fact211) (dec_true Shared03.fact193) (dec_true fact344) (dec_false Shared03.fact200) (dec_false Shared03.fact233) (dec_true Shared03.fact241) (dec_true Shared03.fact215) (dec_false Shared03.fact209) (dec_false Shared03.fact204) (dec_true Shared03.fact197) (dec_true Shared03.fact196) (dec_true fact259) (dec_true Shared03.fact195) (dec_false Shared03.fact243) (dec_true Shared03.fact219) (dec_true Shared03.fact185) (dec_true Shared03.fact188) (dec_true Shared03.fact191) (dec_true Shared03.fact186) (dec_true Shared03.fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact182, Shared03.fact217⟩, realises184⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
