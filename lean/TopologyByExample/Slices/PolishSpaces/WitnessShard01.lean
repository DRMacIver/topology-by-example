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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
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
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesGlue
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp1 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev sp2 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev sp4 := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty (ℕ → ℕ) := inferInstance
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have h5 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h5
  have _h3 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h8 : Nonempty (ℕ → ℕ) := inferInstance
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have h11 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h11
  have _h9 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h23 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h24 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact102 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h29 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h30 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact108 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h35 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h36 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact109 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h41 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h42 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact110 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ fact13 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (sp1)) :=
  propLogic97 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h51 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h52 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic131 _ _ _ Shared03.fact103 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ fact17 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact21 : ¬(CompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact24 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic132 _ _ _ Shared03.fact262 Shared03.fact101 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ fact25 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact27 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic130 _ _ _ Shared03.fact93 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic98 _ _ _ Shared02.fact43 fact27 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact29 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact260 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h78 : Nonempty (ℕ → ℕ) := inferInstance
  have h80 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h80
  have h81 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h81
  have _h79 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic113 _ _ _ Shared02.fact44 fact29 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact32 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact267 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact33 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact258 Shared03.fact98 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic133 _ _ _ _ _ _ _ _ _ _ Shared02.fact18 fact32 Shared02.fact21 fact33 fact34 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact31 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact37 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic126 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact38 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact268 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact39 : SecondCountableTopology (sp1) :=
  propLogic96 _ _ _ Shared02.fact25 fact38 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact40 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact41 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ fact40 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h102 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h95 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact39 fact41 h102
  exact h95
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact44 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact46 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact33 fact45 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact47 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact245 Shared03.fact88 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact48 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact23 fact47 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact49 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact261 Shared03.fact78 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact50 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact51 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact52 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic12 _ _ _ _ fact38 fact51 fact47 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact53 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact52 fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact237 Shared03.fact84 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact5 fact54 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact56 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact18 fact32 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have h129 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h129
  have _h128 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h131 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h131
  have _h130 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h131
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact58 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h135 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h135
  have _h134 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h137 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h137
  have _h136 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h137
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact59 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact359 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact60 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact61 : T1Space (sp3) :=
  propLogic96 _ _ _ Shared02.fact365 Shared03.fact388 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact63 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact62 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact64 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic39 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact65 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact66 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact67 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact68 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic97 _ _ _ fact67 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact69 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic97 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact71 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic97 _ _ _ fact71 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact73 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact74 : ¬(DiscreteTopology (sp3)) :=
  propLogic97 _ _ _ fact73 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact75 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact76 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic97 _ _ _ fact75 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact77 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic96 _ _ _ Shared02.fact351 Shared03.fact382 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact78 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact58 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact79 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact80 : ¬(CompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact81 : RegularSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact360 Shared03.fact403 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact82 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact370 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact83 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact84 : SigmaCompactSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact364 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact85 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact393 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact86 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact87 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h197 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h197
  have _h196 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h199 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h199
  have _h198 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h199
    exact (inferInstance))
  propLogic113 _ _ _ Shared02.fact359 Shared01.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact88 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ Shared02.fact334 Shared01.fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact88 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact91 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared01.fact37 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact92 : SecondCountableTopology (sp3) :=
  propLogic96 _ _ _ Shared02.fact361 Shared03.fact410 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic97 _ _ _ Shared02.fact349 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h214 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h209 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact92 fact93 h214
  exact h209
private theorem fact95 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact347 Shared03.fact374 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact96 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact350 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact97 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact346 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact98 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact369 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact99 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact332 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact100 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact363 Shared03.fact362 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact101 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h228 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h229 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact102 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h232 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h233 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact103 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact104 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic39 _ _ _ Shared02.fact365 fact62 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact105 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact102 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact107 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ Shared02.fact329 Shared02.fact62 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact108 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared02.fact360 Shared02.fact370 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact109 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h250 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h251 : Nonempty (ℕ → Bool) := inferInstance
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact113 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact113 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic112 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact114 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ Shared02.fact329 Shared02.fact62 Shared00.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact115 : ¬(PreconnectedSpace (sp2)) :=
  have h263 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h263
  have _h262 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h265 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h265
  have _h264 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h265
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h269 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h269
  have _h268 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h271 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h271
  have _h270 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h271
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact117 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic97 _ _ _ Shared02.fact359 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact115 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact119 : T1Space (sp2) :=
  propLogic96 _ _ _ Shared02.fact365 Shared02.fact77 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact62 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic39 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact122 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact123 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic97 _ _ _ fact67 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact125 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic97 _ _ _ fact71 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact126 : ¬(DiscreteTopology (sp2)) :=
  propLogic97 _ _ _ fact73 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact127 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic97 _ _ _ fact75 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact128 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic96 _ _ _ Shared02.fact351 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact129 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact130 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact131 : CompactSpace (sp2) :=
  propLogic96 _ _ _ fact107 Shared02.fact61 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact132 : RegularSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact360 Shared02.fact93 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact133 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact370 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact134 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact135 : SigmaCompactSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact364 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact137 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h317 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h317
  have _h316 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h319 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h319
  have _h318 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h319
    exact (inferInstance))
  propLogic113 _ _ _ Shared02.fact359 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact138 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact140 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ Shared02.fact334 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact142 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact143 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ fact107 Shared02.fact61 fact114 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic97 _ _ _ Shared02.fact349 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact145 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact347 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact146 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact350 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact147 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact346 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact148 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact369 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact149 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact332 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact150 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic96 _ _ _ Shared02.fact363 Shared02.fact110 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact151 : ¬(PreconnectedSpace (sp4)) :=
  have h347 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h347
  have h348 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h348
  have _h346 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h350 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h350
  have _h349 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h350
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h354 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h354
  have h355 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h355
  have _h353 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h357 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h357
  have _h356 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h357
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact153 : LocallyConnectedSpace (sp4) :=
  propLogic55 _ _ _ fact29 Shared01.fact28 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact154 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact151 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact155 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic36 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact156 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact157 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact158 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact159 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic36 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ fact13 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h377 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h378 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact105 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic36 _ _ _ fact161 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact163 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h383 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic65 _ _ Shared03.fact249 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact164 : ¬(DiscreteTopology (sp4)) :=
  propLogic36 _ _ _ fact163 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact165 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic36 _ _ _ fact17 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact166 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact152 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact167 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact168 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h394 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h395 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic130 _ _ _ Shared03.fact83 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact169 : ¬(CompactSpace (sp4)) :=
  propLogic36 _ _ _ fact168 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact170 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact264 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact171 : RegularSpace (sp4) :=
  propLogic55 _ _ _ fact170 Shared03.fact403 («conditional_rule.sum-regular» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact172 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact275 Shared03.fact81 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact173 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic55 _ _ _ fact172 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact174 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact171 fact173 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact175 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact256 Shared03.fact95 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact176 : SigmaCompactSpace (sp4) :=
  propLogic55 _ _ _ fact175 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact177 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic36 _ _ _ fact25 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact178 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic56 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact179 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h418 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h418
  have h419 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h419
  have _h417 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h421
  have _h420 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h421
    exact (inferInstance))
  propLogic135 _ _ _ _ _ fact9 Shared03.fact399 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact180 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact179 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact181 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic57 _ _ _ _ _ _ _ _ _ _ fact32 Shared03.fact362 fact27 Shared03.fact347 fact34 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact182 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact180 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact183 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h431 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h432 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic131 _ _ _ Shared03.fact104 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact184 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic51 _ _ _ fact183 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact185 : SecondCountableTopology (sp4) :=
  propLogic55 _ _ _ fact38 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact186 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic36 _ _ _ fact40 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h440 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h435 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact185 fact186 h440
  exact h435
private theorem fact188 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic36 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact189 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic55 _ _ _ fact45 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact190 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic55 _ _ _ fact47 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact191 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic55 _ _ _ fact52 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic55 _ _ _ fact54 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact193 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic55 _ _ _ fact32 Shared03.fact362 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact194 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h454 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h456 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h456
  have _h455 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h456
    exact (inferInstance))
  propLogic99 _ _ _ Shared02.fact11 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact195 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h459 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h461 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h461
  have _h460 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h461
    exact (inferInstance))
  propLogic99 _ _ _ Shared02.fact13 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact196 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared01.fact28 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact197 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic125 _ _ _ Shared00.fact27 Shared02.fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact198 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h470 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h472 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h472
  have _h471 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h472
    exact (inferInstance))
  propLogic97 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact200 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h477 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h477
  have _h476 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h477
    exact (inferInstance))
  propLogic97 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact201 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h480 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h482 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h482
  have _h481 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h482
    exact (inferInstance))
  propLogic97 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact202 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h485 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h487 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h487
  have _h486 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h487
    exact (inferInstance))
  propLogic97 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact203 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h490 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h492 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h492
  have _h491 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h492
    exact (inferInstance))
  propLogic97 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact204 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have h496 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h496
  have _h495 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h496
    exact (inferInstance))
  propLogic32 _ _ Shared02.fact356 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact205 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h499 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h501
  have _h500 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h501
    exact (inferInstance))
  propLogic126 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact206 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h504 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h506 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h506
  have _h505 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h506
    exact (inferInstance))
  propLogic136 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact339 Shared03.fact361 Shared03.fact399 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact207 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic126 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact209 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h515 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h515
  have _h514 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h515
    exact (inferInstance))
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact210 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact33 Shared01.fact29 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact211 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact335 Shared03.fact415 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic98 _ _ _ Shared00.fact36 Shared03.fact393 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic97 _ _ _ Shared02.fact357 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact214 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact354 Shared01.fact26 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact215 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact353 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact216 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic137 _ _ _ _ _ Shared02.fact333 Shared03.fact347 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact217 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact352 Shared03.fact385 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h534 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h536 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h536
  have _h535 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h536
    exact (inferInstance))
  propLogic126 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact219 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h539 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h541 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h541
  have _h540 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h541
    exact (inferInstance))
  propLogic129 _ _ _ _ _ Shared02.fact329 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h544 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h546 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h546
  have _h545 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h546
    exact (inferInstance))
  propLogic126 _ _ _ Shared02.fact348 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact221 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact336 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact222 : T1Space ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact338 Shared03.fact388 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact223 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic3 _ _ _ _ _ fact211 fact221 fact222 fact206 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact224 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact225 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact345 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact226 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact344 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact227 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have h563 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h563
  have _h562 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h563
    exact (inferInstance))
  propLogic42 _ _ _ Shared03.fact347 Shared02.fact367 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact228 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic12 _ _ _ _ fact226 fact227 fact225 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact229 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact331 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact230 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact362 Shared03.fact362 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact231 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h571 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h573 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h573
  have _h572 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h573
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact232 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h576 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h578 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h578
  have _h577 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h578
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact233 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared00.fact35 Shared01.fact28 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact231 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact235 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact338 Shared03.fact388 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact237 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic39 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact238 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact239 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact240 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact241 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact242 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared02.fact356 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact243 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact244 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact339 Shared03.fact382 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact245 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact232 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact246 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact247 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic99 _ _ _ Shared03.fact349 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact248 : RegularSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact336 Shared03.fact403 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ)))
private theorem fact249 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact330 Shared03.fact354 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact250 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (ℕ))))
private theorem fact251 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact335 Shared03.fact415 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact253 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic108 _ _ _ Shared03.fact386 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h623 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h625
  have _h624 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h625
    exact (inferInstance))
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared03.fact399 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact255 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact254 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact256 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ Shared02.fact333 Shared01.fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact255 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact258 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic126 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact259 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact344 Shared03.fact410 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact260 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared02.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h640 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h635 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact259 fact260 h640
  exact h635
private theorem fact262 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact340 Shared03.fact374 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact263 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact341 Shared03.fact379 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact264 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact345 Shared03.fact371 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact368 Shared03.fact423 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact331 Shared03.fact368 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact267 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic96 _ _ _ Shared02.fact362 Shared03.fact362 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact268 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h654 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h656 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h656
  have _h655 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h656
    exact (inferInstance))
  propLogic41 _ _ _ Shared02.fact66 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h659 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h661 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h661
  have _h660 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h661
    exact (inferInstance))
  propLogic41 _ _ _ Shared02.fact68 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact270 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared00.fact35 Shared02.fact134 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic138 _ _ _ Shared00.fact27 Shared02.fact65 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic7 _ _ fact271 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact273 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h670 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h672 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h672
  have _h671 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h672
    exact (inferInstance))
  propLogic36 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact274 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h675 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h677 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h677
  have _h676 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h677
    exact (inferInstance))
  propLogic36 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact275 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h680 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h682 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h682
  have _h681 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h682
    exact (inferInstance))
  propLogic36 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact276 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h685 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h687 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h687
  have _h686 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h687
    exact (inferInstance))
  propLogic36 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h690 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h692 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h692
  have _h691 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h692
    exact (inferInstance))
  propLogic36 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact278 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have h696 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h696
  have _h695 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h696
    exact (inferInstance))
  propLogic32 _ _ Shared02.fact356 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact279 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h699 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h701 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h701
  have _h700 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h701
    exact (inferInstance))
  propLogic51 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact280 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h704 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h706 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h706
  have _h705 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h706
    exact (inferInstance))
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact339 Shared02.fact126 Shared02.fact105 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact281 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic36 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic51 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact283 : CompactSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact329 Shared02.fact61 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact284 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared00.fact33 Shared02.fact133 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact285 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact335 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact286 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic49 _ _ _ Shared00.fact36 Shared02.fact135 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic36 _ _ _ Shared02.fact357 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact288 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact354 Shared02.fact81 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact289 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact353 Shared02.fact80 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact290 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic44 _ _ _ _ _ Shared02.fact333 Shared02.fact55 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact291 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact352 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h733 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h733
  have _h732 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h733
    exact (inferInstance))
  propLogic51 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact293 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h736 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h738 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h738
  have _h737 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h738
    exact (inferInstance))
  propLogic140 _ _ _ _ _ Shared02.fact329 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h741 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h743 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h743
  have _h742 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h743
    exact (inferInstance))
  propLogic51 _ _ _ Shared02.fact348 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact295 : RegularSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact336 Shared02.fact93 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact296 : T1Space ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact338 Shared02.fact77 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact297 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic3 _ _ _ _ _ fact285 fact295 fact296 fact280 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact298 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact299 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact345 Shared02.fact127 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact300 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact344 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact301 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have h760 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h760
  have _h759 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h760
    exact (inferInstance))
  propLogic42 _ _ _ Shared02.fact55 Shared02.fact367 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic12 _ _ _ _ fact300 fact301 fact299 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact331 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact304 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic26 _ _ _ Shared02.fact362 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact305 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h768 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h770 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h770
  have _h769 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h770
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h773 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h775 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h775
  have _h774 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h775
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact307 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared00.fact35 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact305 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact309 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact338 Shared02.fact77 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic39 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact312 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact313 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact314 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact316 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact356 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact318 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact339 Shared02.fact130 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact319 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact306 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact320 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic7 _ _ fact305 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact321 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact329 Shared02.fact61 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact322 : RegularSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact336 Shared02.fact93 («conditional_rule.sum-regular» (X := (Circle)) (Y := (Bool)))
private theorem fact323 : WeaklyLocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact330 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact324 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (Bool))))
private theorem fact325 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact335 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact327 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h820 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h822 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h822
  have _h821 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h822
    exact (inferInstance))
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact105 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact329 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact328 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact330 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic26 _ _ _ Shared02.fact333 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact329 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact332 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic51 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact333 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared02.fact329 Shared02.fact61 Shared00.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact335 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact340 Shared02.fact128 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact341 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact345 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact338 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact368 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact339 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact331 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact340 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact362 Shared02.fact110 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ Shared00.fact46 Shared00.fact61 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact342 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact343 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_hasCountableDispersionSet
private theorem fact344 : LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ Shared00.fact50 Shared00.fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact345 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact346 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact347 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic100 _ _ _ _ _ Shared00.fact55 Shared00.fact74 Shared00.fact51 fact345 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact346 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact349 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_embeddableInRealLine
private theorem fact350 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ _ _ _ Shared00.fact66 Shared00.fact50 Shared00.fact60 fact343 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact351 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact352 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ _ _ fact351 Shared00.fact74 Shared00.fact50 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact353 : PerfectlyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ Shared00.fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact354 : CompletelyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic12 _ _ _ _ Shared00.fact74 fact354 fact352 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact356 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact243 Shared03.fact86 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact357 : PreconnectedSpace (sp0) :=
  propLogic26 _ _ _ fact356 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact358 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact242 Shared03.fact85 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact359 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic26 _ _ _ fact358 Shared03.fact316 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact360 : LocallyConnectedSpace (sp0) :=
  propLogic26 _ _ _ fact29 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact361 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
private theorem fact362 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have h885 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h885
  have h886 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h886
  have _h884 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic7 _ _ fact361 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact363 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic138 _ _ _ fact362 Shared03.fact324 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact364 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact363 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact365 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h893 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h893
  have h894 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h894
  have _h892 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h895 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact7 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact366 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h899 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h899
  have h900 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h900
  have _h898 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h901 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact9 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact367 : ¬(TotallySeparatedSpace (sp0)) :=
  have h905 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h905
  have h906 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h906
  have _h904 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h907 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact11 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h911 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h911
  have h912 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h912
  have _h910 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h913 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact13 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h917 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h917
  have h918 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h918
  have _h916 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h919 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact161 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact370 : ¬(DiscreteTopology (sp0)) :=
  have _h922 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic32 _ _ fact163 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact371 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h926 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h926
  have h927 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h927
  have _h925 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h928 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ fact17 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact372 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact373 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact270 Shared03.fact91 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact374 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h936 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h936
  have h937 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h937
  have _h935 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h938 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic35 _ _ _ _ _ _ _ _ _ _ _ _ _ fact372 fact373 fact27 Shared03.fact343 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact375 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact376 : ContractibleSpace (sp0) :=
  propLogic55 _ _ _ fact375 Shared03.fact315 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact377 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic51 _ _ _ fact361 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact378 : ¬(CompactSpace (sp0)) :=
  have h946 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h946
  have h947 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h947
  have _h945 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h948 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic36 _ _ _ fact168 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact379 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h953 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h953
  have h954 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h954
  have _h952 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h955 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic41 _ _ _ Shared03.fact345 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact380 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact379 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact381 : ¬(SigmaCompactSpace (sp0)) :=
  have h960 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h960
  have h961 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h961
  have _h959 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h962 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact382 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic49 _ _ _ fact25 Shared03.fact338 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact383 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic36 _ _ _ fact27 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact384 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic24 _ _ _ Shared03.fact269 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact385 : T2Space (sp0) :=
  propLogic26 _ _ _ fact384 Shared03.fact342 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact386 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ fact385 fact380 fact382 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact386 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact388 : SecondCountableTopology (sp0) :=
  propLogic26 _ _ _ fact38 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact389 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic26 _ _ _ fact54 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact390 : BaireSpace (sp0) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact391 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic100 _ _ _ _ _ fact357 fact388 fact390 fact386 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact387 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact393 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h988 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h988
  have h989 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h989
  have _h987 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h990 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ fact183 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact394 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h995 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h995
  have h996 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h996
  have _h994 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h997 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic138 _ _ _ fact7 Shared03.fact339 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h999 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h992 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact388 fact394 h999
  exact h992
private theorem fact396 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h1002 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1002
  have h1003 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1003
  have _h1001 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1004 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic51 _ _ _ fact43 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact397 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h1008 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1008
  have h1009 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1009
  have _h1007 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1010 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic33 _ _ _ Shared03.fact330 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact398 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h1014 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1014
  have h1015 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1015
  have _h1013 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1016 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic33 _ _ _ Shared03.fact328 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact399 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h1020 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1020
  have h1021 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1021
  have _h1019 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1022 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic33 _ _ _ Shared03.fact327 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact400 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic26 _ _ _ fact32 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact401 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic138 _ _ _ Shared03.fact248 Shared03.fact92 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact402 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact403 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact404 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact403 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact405 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact404 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h1035 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * - 
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h1034 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact38 fact40 h1035
  exact h1034
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact0, fact1, fact2, fact3, fact6, fact8, fact10, fact12, fact14, fact15, fact16, fact18, fact5, fact19, fact20, fact21, fact23, fact24, fact26, fact28, fact30, fact31, fact35, fact36, fact37, fact42, fact41, fact44, fact46, fact48, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact18) (dec_false fact5) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact42) (dec_false fact41) (dec_false fact44) (dec_true fact46) (dec_true fact48) (dec_true fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact55, fact56⟩, realises2⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact57, fact58, fact59, fact60, fact64, fact63, fact66, fact68, fact70, fact72, fact74, fact76, fact77, fact78, fact79, fact80, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact94, fact93, fact95, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact64) (dec_false fact63) (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact83) (dec_true fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact94) (dec_false fact93) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact99, fact100⟩, realises61⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact101, fact102, Shared02.fact359, fact103, fact104, fact62, fact65, fact67, fact69, fact71, fact73, fact75, Shared02.fact351, fact105, fact106, fact107, fact108, Shared02.fact364, fact109, Shared02.fact358, fact110, fact111, Shared02.fact334, fact112, fact113, fact114, Shared02.fact349, Shared02.fact347, Shared02.fact350, Shared02.fact346, Shared02.fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact101) (dec_false fact102) (dec_false Shared02.fact359) (dec_false fact103) (dec_false fact104) (dec_false fact62) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_true Shared02.fact351) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true Shared02.fact364) (dec_false fact109) (dec_false Shared02.fact358) (dec_false fact110) (dec_false fact111) (dec_true Shared02.fact334) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false Shared02.fact349) (dec_true Shared02.fact347) (dec_true Shared02.fact350) (dec_true Shared02.fact346) (dec_true Shared02.fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨Shared02.fact332, Shared02.fact363⟩, realises64⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact115, fact116, fact117, fact118, fact121, fact120, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact121) (dec_false fact120) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_true fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact149, fact150⟩, realises67⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact151, fact152, fact153, fact154, fact156, fact157, fact158, fact159, fact160, fact162, fact164, fact165, fact155, fact166, fact167, fact169, fact174, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact184, fact187, fact186, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_false fact155) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_true fact174) (dec_true fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_false fact187) (dec_false fact186) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact192, fact193⟩, realises121⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact223, fact224, fact225, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact229, fact230⟩, realises135⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact231, fact232, fact233, fact234, fact237, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact261, fact260, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact237) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact250) (dec_true fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact261) (dec_false fact260) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact266, fact267⟩, realises140⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact297, fact298, fact299, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact303, fact304⟩, realises144⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact305, fact306, fact307, fact308, fact311, fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact311) (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact339, fact340⟩, realises148⟩
-- 1100000000001111110000000001111: closed-infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom) ∧ (ContractibleSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom) ∧ (CompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) := ⟨Shared00.fact55, Shared00.fact68, Shared00.fact57, fact341, fact342, Shared00.fact76, Shared00.fact69, Shared00.fact77, Shared00.fact78, Shared00.fact72, Shared00.fact58, Shared00.fact70, fact343, Shared00.fact56, Shared00.fact54, Shared00.fact47, fact344, Shared00.fact66, Shared00.fact67, Shared00.fact62, fact345, fact346, fact347, fact348, Shared00.fact71, Shared00.fact65, fact349, fact350, fact351, fact352, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.ClosedInfiniteBroom) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared00.fact55) (dec_true Shared00.fact68) (dec_false Shared00.fact57) (dec_false fact341) (dec_false fact342) (dec_false Shared00.fact76) (dec_false Shared00.fact69) (dec_false Shared00.fact77) (dec_false Shared00.fact78) (dec_false Shared00.fact72) (dec_false Shared00.fact58) (dec_false Shared00.fact70) (dec_true fact343) (dec_true Shared00.fact56) (dec_true Shared00.fact54) (dec_true Shared00.fact47) (dec_true fact344) (dec_true Shared00.fact66) (dec_false Shared00.fact67) (dec_false Shared00.fact62) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false Shared00.fact71) (dec_false Shared00.fact65) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedInfiniteBroom), inferInstance, ⟨Shared00.fact53, Shared00.fact75⟩, realises165⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact357, fact359, fact360, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact374, fact376, fact377, fact378, fact380, fact381, fact382, fact383, fact386, fact387, fact391, fact392, fact393, fact395, fact394, fact396, fact397, fact398, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact357) (dec_true fact359) (dec_true fact360) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact374) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact386) (dec_false fact387) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact395) (dec_false fact394) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact389, fact400⟩, realises171⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact356, fact358, fact29, fact401, fact402, fact7, fact9, fact11, fact13, fact161, fact163, fact17, fact4, fact375, fact361, fact168, fact33, fact175, fact25, fact27, fact403, fact404, fact34, fact405, fact183, fact406, fact40, fact43, fact45, fact47, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact356) (dec_true fact358) (dec_true fact29) (dec_false fact401) (dec_false fact402) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact161) (dec_false fact163) (dec_false fact17) (dec_false fact4) (dec_true fact375) (dec_false fact361) (dec_false fact168) (dec_true fact33) (dec_true fact175) (dec_false fact25) (dec_false fact27) (dec_false fact403) (dec_false fact404) (dec_false fact34) (dec_false fact405) (dec_false fact183) (dec_false fact406) (dec_false fact40) (dec_false fact43) (dec_true fact45) (dec_true fact47) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact54, fact32⟩, realises176⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
