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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h3 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h6 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h7 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(DiscreteTopology (sp1)) :=
  propLogic97 _ _ _ Shared03.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact15 : ¬(CompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact16 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact17 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact18 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic98 _ _ _ Shared03.fact28 Shared03.fact293 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h48 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h49 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic113 _ _ _ Shared03.fact24 Shared03.fact297 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic143 _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared03.fact303 Shared03.fact32 Shared03.fact292 Shared03.fact16 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact22 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact25 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic126 _ _ _ Shared03.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact26 : SecondCountableTopology (sp1) :=
  propLogic96 _ _ _ Shared03.fact14 Shared03.fact283 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic97 _ _ _ Shared03.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h64 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h59 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact26 fact27 h64
  exact h59
private theorem fact29 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact30 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact33 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact7 Shared03.fact278 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact39 Shared03.fact303 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h78 : Nonempty (ℕ → Bool) := inferInstance
  have _h79 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact36 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h82 : Nonempty (ℕ → Bool) := inferInstance
  have _h83 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact37 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic97 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact38 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact39 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact40 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact298 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact42 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact305 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact43 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact306 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact44 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact45 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic97 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact46 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic97 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact47 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact299 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact48 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact36 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact49 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact50 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact51 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact52 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact53 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic97 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact55 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic98 _ _ _ Shared02.fact84 Shared03.fact293 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact56 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h124 : Nonempty (ℕ → Bool) := inferInstance
  have _h125 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic113 _ _ _ Shared02.fact97 Shared03.fact297 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact57 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact58 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic1 _ _ _ Shared02.fact85 Shared03.fact282 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact60 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic126 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact61 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic96 _ _ _ Shared02.fact74 Shared03.fact283 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact62 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h140 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h135 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact61 fact62 h140
  exact h135
private theorem fact64 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact65 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact66 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact67 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic99 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic96 _ _ _ Shared02.fact57 Shared03.fact278 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact69 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic96 _ _ _ Shared02.fact111 Shared03.fact303 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact70 : ¬(PreconnectedSpace (sp0)) :=
  have h155 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h155
  have _h154 : Nonempty (sp1) := inferInstance
  have h157 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h157
  have _h156 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h157
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h161 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h161
  have _h160 : Nonempty (sp1) := inferInstance
  have h163 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h163
  have _h162 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h163
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact72 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic97 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact70 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic97 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp1)) (Y := (Bool)))
private theorem fact75 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ fact6 («conditional_rule.sum-totally-path-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact77 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ fact7 («conditional_rule.sum-totally-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact78 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (Bool)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ fact9 («conditional_rule.sum-zero-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic97 _ _ _ fact10 («conditional_rule.sum-scattered» (X := (sp1)) (Y := (Bool)))
private theorem fact81 : ¬(DiscreteTopology (sp0)) :=
  propLogic97 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (Bool)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic97 _ _ _ fact12 («conditional_rule.sum-punctiform» (X := (sp1)) (Y := (Bool)))
private theorem fact83 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact84 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact85 : ¬(CompactSpace (sp0)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.sum-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact86 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic97 _ _ _ fact16 («conditional_rule.sum-weakly-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact87 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact86 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact88 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic97 _ _ _ fact18 («conditional_rule.sum-sigma-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact89 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact90 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h205 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h205
  have _h204 : Nonempty (sp1) := inferInstance
  have h207 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h207
  have _h206 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h207
    exact (inferInstance))
  propLogic113 _ _ _ fact2 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp1)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact93 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ fact34 Shared02.fact110 fact20 Shared02.fact55 fact23 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (Bool)))
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact95 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact96 : SecondCountableTopology (sp0) :=
  propLogic96 _ _ _ fact26 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (sp1)) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic97 _ _ _ fact27 («conditional_rule.sum-embeddable-in-real-line» (X := (sp1)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h222 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h217 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact96 fact97 h222
  exact h217
private theorem fact99 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic97 _ _ _ fact29 («conditional_rule.sum-dim-at-most-one» (X := (sp1)) (Y := (Bool)))
private theorem fact100 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ fact30 («conditional_rule.sum-finite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ fact31 («conditional_rule.sum-countable-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact102 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ fact32 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic96 _ _ _ fact33 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (sp1)) (Y := (Bool)))
private theorem fact104 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic96 _ _ _ fact34 Shared02.fact110 («conditional_rule.sum-separable» (X := (sp1)) (Y := (Bool)))
private theorem fact105 : ¬(PreconnectedSpace (sp2)) :=
  have h237 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h237
  have _h236 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h239 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h239
  have _h238 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h239
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact106 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h243 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h243
  have _h242 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h245 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h245
  have _h244 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h245
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact107 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact37 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact105 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact109 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic97 _ _ _ fact39 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact41 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact112 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact42 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact113 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic97 _ _ _ fact43 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact114 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic97 _ _ _ fact45 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact116 : ¬(DiscreteTopology (sp2)) :=
  propLogic97 _ _ _ fact46 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic97 _ _ _ fact47 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact118 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact119 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact120 : ¬(CompactSpace (sp2)) :=
  propLogic97 _ _ _ fact50 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact121 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic97 _ _ _ fact51 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact122 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact121 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact123 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic97 _ _ _ fact53 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact124 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact125 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h287 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h287
  have _h286 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h289 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h289
  have _h288 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h289
    exact (inferInstance))
  propLogic113 _ _ _ fact37 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact127 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact126 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact128 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact58 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact127 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact130 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact131 : SecondCountableTopology (sp2) :=
  propLogic96 _ _ _ fact61 Shared02.fact73 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact132 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic97 _ _ _ fact62 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h304 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h299 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact131 fact132 h304
  exact h299
private theorem fact134 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic97 _ _ _ fact64 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact136 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact66 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact67 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact138 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic96 _ _ _ fact68 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact139 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic96 _ _ _ fact69 Shared02.fact110 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact140 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h318 : Nonempty (ℕ → ℝ) := inferInstance
  have _h319 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact141 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h322 : Nonempty (ℕ → ℝ) := inferInstance
  have _h323 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact142 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact143 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact140 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact144 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact145 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact298 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact147 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact305 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact306 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact149 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact151 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact299 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact153 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact141 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact154 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact155 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact156 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact157 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact156 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact158 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact159 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ Shared03.fact292 Shared02.fact21 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact160 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic49 _ _ _ Shared03.fact293 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact161 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h364 : Nonempty (ℕ → ℝ) := inferInstance
  have _h365 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic196 _ _ _ Shared03.fact297 Shared02.fact44 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact162 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact163 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic26 _ _ _ Shared03.fact282 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact164 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact162 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact165 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact166 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ Shared03.fact283 Shared02.fact25 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact167 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h380 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h375 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact166 fact167 h380
  exact h375
private theorem fact169 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact170 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact171 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact172 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ Shared03.fact278 Shared02.fact5 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact174 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ Shared03.fact303 Shared02.fact18 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h394 : Nonempty (ℕ → ℕ) := inferInstance
  have h396 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h396
  have _h395 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact176 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h399 : Nonempty (ℕ → ℕ) := inferInstance
  have h401 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h401
  have _h400 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact177 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact178 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact175 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact179 : T1Space (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact270 Shared01.fact104 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact180 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact31 fact179 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact181 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact181 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact183 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic39 _ _ _ fact180 fact182 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact184 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact185 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact184 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact186 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact273 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact187 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact186 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact188 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact276 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact189 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact188 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact191 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact263 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact193 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact192 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact194 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact251 Shared01.fact92 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact195 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact42 fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact196 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact197 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic7 _ _ fact175 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact198 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact199 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact200 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact199 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact201 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic97 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact202 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic130 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact203 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic99 _ _ _ fact202 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact204 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic230 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact205 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic108 _ _ _ fact204 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact206 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact260 Shared01.fact94 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact207 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h464 : Nonempty (ℕ → ℕ) := inferInstance
  have h466 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h466
  have _h465 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic113 _ _ _ Shared02.fact44 fact206 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact210 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic24 _ _ _ fact209 Shared01.fact87 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact211 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic1 _ _ _ Shared02.fact22 fact210 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact213 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic126 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact214 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact237 Shared01.fact83 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact215 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact5 fact214 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact216 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact244 Shared01.fact79 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact217 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact32 fact216 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h487 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h478 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic203 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact215 fact217 fact211 fact200 h487
    exact h478
private theorem fact219 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact246 Shared01.fact89 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact220 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact27 fact219 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact221 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact250 Shared01.fact91 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact222 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact33 fact221 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact223 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact245 Shared01.fact88 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact23 fact223 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact274 Shared01.fact106 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact226 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact52 fact225 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact227 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact267 Shared01.fact101 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
private theorem fact228 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic96 _ _ _ Shared02.fact18 fact227 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact229 : ¬(PreconnectedSpace (sp3)) :=
  have h510 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h510
  have _h509 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h511 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact230 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h515 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h515
  have _h514 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h516 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact231 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic97 _ _ _ Shared02.fact359 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact232 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact229 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact233 : T1Space (sp3) :=
  propLogic96 _ _ _ Shared02.fact365 Shared03.fact270 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact234 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact272 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact235 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic39 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact236 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact237 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact273 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact238 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact276 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact266 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact240 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ Shared03.fact249 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact241 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact263 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact242 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic96 _ _ _ Shared02.fact351 Shared03.fact251 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact243 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact230 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact244 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact245 : ¬(CompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact236 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact246 : RegularSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact360 Shared03.fact264 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact247 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact370 Shared03.fact275 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact248 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact249 : SigmaCompactSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact364 Shared03.fact256 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact250 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared03.fact262 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact251 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic98 _ _ _ Shared02.fact358 Shared03.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact252 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h562 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h562
  have _h561 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h563 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic113 _ _ _ Shared02.fact359 Shared03.fact260 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact253 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact252 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact254 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ Shared02.fact334 fact209 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact255 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact253 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact256 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared03.fact265 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact257 : SecondCountableTopology (sp3) :=
  propLogic96 _ _ _ Shared02.fact361 Shared03.fact268 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact258 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic97 _ _ _ Shared02.fact349 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h578 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h573 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact257 fact258 h578
  exact h573
private theorem fact260 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact347 Shared03.fact246 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact261 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact350 Shared03.fact250 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact262 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact346 Shared03.fact245 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact263 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact369 Shared03.fact274 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact264 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact332 Shared03.fact237 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact265 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ Shared02.fact363 Shared03.fact267 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact266 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h592 : Nonempty (ℕ → ℝ) := inferInstance
  have h594 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h594
  have _h593 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h594
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h597 : Nonempty (ℕ → ℝ) := inferInstance
  have h599 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h599
  have _h598 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h599
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact268 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared03.fact297 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact269 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact266 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact270 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact270 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact272 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact298 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact273 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact305 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact274 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact306 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact275 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact302 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact277 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact289 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact278 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact299 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact279 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact267 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact280 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact281 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact282 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact283 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact282 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact284 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact285 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic41 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact286 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact287 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h640 : Nonempty (ℕ → ℝ) := inferInstance
  have h642 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h642
  have _h641 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h642
    exact (inferInstance))
  propLogic135 _ _ _ _ _ Shared03.fact305 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact289 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic26 _ _ _ Shared03.fact282 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact290 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact288 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact291 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic33 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact292 : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared03.fact283 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact293 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h657 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
  have h652 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) fact292 fact293 h657
  exact h652
private theorem fact295 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact297 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact298 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact299 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared03.fact278 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact300 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared03.fact303 Shared02.fact110 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact301 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h671 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h672 : Nonempty Unit := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact302 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h675 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h676 : Nonempty Unit := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact301 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact304 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic39 _ _ _ fact179 fact181 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact266 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact306 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact249 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact307 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact302 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact308 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact309 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic229 _ _ _ Shared03.fact236 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact310 : RegularSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact264 Shared01.fact99 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (Unit)))
private theorem fact311 : WeaklyLocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact275 Shared01.fact107 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact312 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic1 _ _ _ fact310 fact311 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℝ ⊕ Unit)))
private theorem fact313 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic228 _ _ _ Shared03.fact256 Shared01.fact102 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact314 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h702 : Nonempty Unit := inferInstance
  propLogic135 _ _ _ _ _ Shared03.fact271 Shared01.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact315 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact314 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact315 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic231 _ _ _ Shared03.fact265 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact318 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) := TopologyByExample.PolishSpaces.realLinePlusPoint_not_linearlyOrderable
private theorem fact319 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared00.fact331 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact320 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic23 _ _ _ Shared00.fact330 Shared00.fact324 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact321 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ Shared00.fact325 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact322 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ _ Shared00.fact308 Shared00.fact311 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact323 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ _ Shared00.fact328 Shared00.fact324 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact324 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact325 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic19 _ _ _ Shared00.fact327 Shared00.fact337 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact326 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic61 _ _ Shared03.fact243 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact327 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic61 _ _ Shared03.fact242 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact328 : T1Space (ℕ → ℝ) :=
  propLogic61 _ _ Shared03.fact270 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact329 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic39 _ _ _ fact328 Shared03.fact298 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact330 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic7 _ _ Shared03.fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact331 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact332 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic232 _ _ _ _ Shared03.fact247 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact333 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact334 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h737 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * - 
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h736 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) Shared03.fact283 Shared03.fact290 h737
  exact h736
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic182 _ _ _ Shared03.fact269 Shared03.fact263 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact337 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact336 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact338 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
-- 0000000000000000000000000000000: sum(comb-space, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact28, fact27, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact33, fact34⟩, realises0⟩
-- 0000000000000000000000100000000: sum(cantor-set, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact35, fact36, fact37, fact38, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact39, fact48, fact49, fact50, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact63, fact62, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact39) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact63) (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact68, fact69⟩, realises4⟩
-- 0000000000000000000100000000000: sum(sum(comb-space, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact74, fact83, fact84, fact85, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact98, fact97, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact74) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact103, fact104⟩, realises6⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact109, fact118, fact119, fact120, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact133, fact132, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact109) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact138, fact139⟩, realises11⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact140, fact141, fact142, fact143, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact144, fact153, fact154, fact155, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact168, fact167, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact144) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact168) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact173, fact174⟩, realises14⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact175, fact176, fact177, fact178, fact183, fact182, fact185, fact187, fact189, fact190, fact191, fact193, fact195, fact196, fact197, fact198, fact200, fact201, fact203, fact205, fact207, fact208, fact211, fact212, fact213, fact218, fact217, fact220, fact222, fact224, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact183) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact193) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact203) (dec_true fact205) (dec_false fact207) (dec_false fact208) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_true fact218) (dec_true fact217) (dec_true fact220) (dec_true fact222) (dec_true fact224) (dec_true fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact215, fact228⟩, realises55⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact229, fact230, fact231, fact232, fact235, fact234, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact259, fact258, fact260, fact261, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact235) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact259) (dec_false fact258) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact264, fact265⟩, realises59⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact266, fact267, fact268, fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact270, fact279, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact294, fact293, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact270) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact294) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact299, fact300⟩, realises108⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact301, fact302, fact206, fact303, fact304, fact181, fact184, fact186, fact188, fact305, fact306, fact192, fact194, fact307, fact308, fact309, fact312, fact313, fact202, fact204, fact314, fact315, fact210, fact316, fact317, fact318, fact216, fact219, fact221, fact223, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact301) (dec_false fact302) (dec_true fact206) (dec_false fact303) (dec_false fact304) (dec_false fact181) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact305) (dec_false fact306) (dec_false fact192) (dec_true fact194) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact312) (dec_true fact313) (dec_false fact202) (dec_true fact204) (dec_false fact314) (dec_false fact315) (dec_true fact210) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact216) (dec_true fact219) (dec_true fact221) (dec_true fact223) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact214, fact227⟩, realises141⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨Shared00.fact316, Shared00.fact315, fact319, fact320, fact321, Shared00.fact341, Shared00.fact335, Shared00.fact342, Shared00.fact344, Shared00.fact339, Shared00.fact324, Shared00.fact336, Shared00.fact325, Shared00.fact317, Shared00.fact327, Shared00.fact305, fact322, Shared00.fact333, Shared00.fact334, fact323, Shared00.fact328, Shared00.fact310, fact324, fact325, Shared00.fact338, Shared00.fact329, Shared00.fact326, Shared00.fact322, Shared00.fact318, Shared00.fact321, Shared00.fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true Shared00.fact316) (dec_true Shared00.fact315) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false Shared00.fact341) (dec_false Shared00.fact335) (dec_false Shared00.fact342) (dec_false Shared00.fact344) (dec_false Shared00.fact339) (dec_false Shared00.fact324) (dec_false Shared00.fact336) (dec_false Shared00.fact325) (dec_false Shared00.fact317) (dec_true Shared00.fact327) (dec_true Shared00.fact305) (dec_true fact322) (dec_true Shared00.fact333) (dec_false Shared00.fact334) (dec_false fact323) (dec_true Shared00.fact328) (dec_true Shared00.fact310) (dec_true fact324) (dec_false fact325) (dec_false Shared00.fact338) (dec_false Shared00.fact329) (dec_false Shared00.fact326) (dec_false Shared00.fact322) (dec_true Shared00.fact318) (dec_true Shared00.fact321) (dec_true Shared00.fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared00.fact312, Shared00.fact340⟩, realises170⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨fact326, fact327, Shared03.fact297, fact329, fact330, Shared03.fact298, Shared03.fact305, Shared03.fact306, Shared03.fact307, Shared03.fact302, Shared03.fact289, Shared03.fact299, Shared03.fact291, fact331, fact332, Shared03.fact277, Shared03.fact296, Shared03.fact304, Shared03.fact292, Shared03.fact293, Shared03.fact294, fact334, Shared03.fact282, fact333, Shared03.fact301, fact335, Shared03.fact290, Shared03.fact288, Shared03.fact287, Shared03.fact285, Shared03.fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true fact326) (dec_true fact327) (dec_true Shared03.fact297) (dec_false fact329) (dec_false fact330) (dec_false Shared03.fact298) (dec_false Shared03.fact305) (dec_false Shared03.fact306) (dec_false Shared03.fact307) (dec_false Shared03.fact302) (dec_false Shared03.fact289) (dec_false Shared03.fact299) (dec_false Shared03.fact291) (dec_true fact331) (dec_false fact332) (dec_false Shared03.fact277) (dec_false Shared03.fact296) (dec_false Shared03.fact304) (dec_true Shared03.fact292) (dec_false Shared03.fact293) (dec_true Shared03.fact294) (dec_true fact334) (dec_true Shared03.fact282) (dec_true fact333) (dec_false Shared03.fact301) (dec_false fact335) (dec_false Shared03.fact290) (dec_false Shared03.fact288) (dec_false Shared03.fact287) (dec_false Shared03.fact285) (dec_false Shared03.fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared03.fact278, Shared03.fact303⟩, realises173⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact243, Shared03.fact242, Shared03.fact260, fact336, fact337, Shared03.fact272, Shared03.fact271, Shared03.fact273, Shared03.fact276, Shared03.fact266, Shared03.fact249, Shared03.fact263, Shared03.fact251, fact338, Shared03.fact247, Shared03.fact236, Shared03.fact258, Shared03.fact256, Shared03.fact262, Shared03.fact253, Shared03.fact252, Shared03.fact235, fact209, Shared03.fact233, Shared03.fact265, Shared03.fact238, Shared03.fact244, Shared03.fact246, Shared03.fact250, Shared03.fact245, Shared03.fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact243) (dec_true Shared03.fact242) (dec_true Shared03.fact260) (dec_false fact336) (dec_false fact337) (dec_false Shared03.fact272) (dec_false Shared03.fact271) (dec_false Shared03.fact273) (dec_false Shared03.fact276) (dec_false Shared03.fact266) (dec_false Shared03.fact249) (dec_false Shared03.fact263) (dec_true Shared03.fact251) (dec_true fact338) (dec_false Shared03.fact247) (dec_false Shared03.fact236) (dec_true Shared03.fact258) (dec_true Shared03.fact256) (dec_false Shared03.fact262) (dec_false Shared03.fact253) (dec_true Shared03.fact252) (dec_true Shared03.fact235) (dec_true fact209) (dec_true Shared03.fact233) (dec_false Shared03.fact265) (dec_true Shared03.fact238) (dec_true Shared03.fact244) (dec_true Shared03.fact246) (dec_true Shared03.fact250) (dec_true Shared03.fact245) (dec_true Shared03.fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact237, Shared03.fact267⟩, realises186⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
