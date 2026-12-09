/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp2 := (ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp3 := (ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp4 := (ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := ((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp6 := ((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace (sp3)) :=
  have _h2 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h6 : Nonempty (ℕ → ℕ) := inferInstance
  have _h7 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic41 _ _ _ Shared03.fact125 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_totallyPathDisconnected
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact6 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact8 : ¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact8 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic41 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact12 : ¬(ZeroDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ Shared03.fact115 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact13 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact12 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact14 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact15 : ¬(DiscreteTopology (sp3)) :=
  propLogic36 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact16 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic41 _ _ _ fact16 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact18 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact19 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact20 : ¬(CompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact21 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact22 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic14 _ _ fact21 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact23 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact24 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum) :=
  propLogic48 _ _ Shared03.fact126 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic41 _ _ _ fact24 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact26 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic56 _ _ _ Shared03.fact126 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact27 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h58 : Nonempty (ℕ → ℕ) := inferInstance
  have _h59 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic156 _ _ _ _ _ Shared02.fact41 fact8 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact27 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact29 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ Shared03.fact119 Shared03.fact113 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared02.fact18 Shared03.fact127 Shared02.fact21 fact29 fact30 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic51 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact34 : SecondCountableTopology (sp3) :=
  propLogic55 _ _ _ Shared02.fact25 Shared03.fact118 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact35 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) :=
  propLogic7 _ _ Shared03.fact115 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic41 _ _ _ fact35 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h78 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h71 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact34 fact36 h78
  exact h71
private theorem fact38 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact121 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact39 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact40 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact115 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact41 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact52 Shared03.fact128 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact42 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact5 Shared03.fact114 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact43 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact18 Shared03.fact127 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact44 : ¬(PreconnectedSpace (sp6)) :=
  have h94 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h94
  have h95 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h95
  have h93 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h93
  have _h92 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h97 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h97
  have _h96 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h97
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h102 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h102
  have h103 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h103
  have h101 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h101
  have _h100 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h105 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h105
  have _h104 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h105
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact46 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact390 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact47 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact44 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact48 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic97 _ _ _ Shared02.fact389 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact49 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact50 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact414 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact51 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact408 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact417 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact429 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact54 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact394 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact55 : ¬(DiscreteTopology (sp6)) :=
  propLogic97 _ _ _ Shared02.fact383 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact393 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact57 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact45 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact58 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact59 : ¬(CompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact371 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact60 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact423 («conditional_rule.sum-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact61 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic14 _ _ fact60 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact62 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact405 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h148 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h148
  have h149 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h149
  have h147 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h147
  have _h146 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h151 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h151
  have _h150 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h151
    exact (inferInstance))
  propLogic113 _ _ _ Shared02.fact390 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact67 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic1 _ _ _ Shared02.fact376 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact70 : SecondCountableTopology (sp6) :=
  propLogic96 _ _ _ Shared02.fact402 Shared02.fact73 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic97 _ _ _ Shared02.fact385 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h166 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h161 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact70 fact71 h166
  exact h161
private theorem fact73 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic97 _ _ _ Shared02.fact382 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact74 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact387 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact75 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact380 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact76 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact422 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact374 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact78 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact404 Shared02.fact110 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact79 : ¬(PreconnectedSpace (sp4)) :=
  have h181 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h181
  have h182 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h182
  have _h180 : Nonempty (ℝ × ℝ) := inferInstance
  have _h183 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact80 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h187 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h187
  have h188 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h188
  have _h186 : Nonempty (ℝ × ℝ) := inferInstance
  have _h189 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact81 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic41 _ _ _ Shared02.fact226 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact79 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact83 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic36 _ _ _ Shared02.fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact84 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact413 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact407 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact87 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact416 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact88 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic36 _ _ _ Shared01.fact151 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : ¬(DiscreteTopology (sp4)) :=
  propLogic41 _ _ _ Shared02.fact221 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact91 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact392 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact92 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact93 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact94 : ¬(CompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact95 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact96 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact95 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact97 : SigmaCompactSpace (sp4) :=
  propLogic55 _ _ _ Shared01.fact159 Shared02.fact232 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared02.fact227 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact99 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic56 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h231 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h231
  have h232 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h232
  have _h230 : Nonempty (ℝ × ℝ) := inferInstance
  have _h233 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic196 _ _ _ Shared01.fact142 Shared02.fact226 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic160 _ _ _ _ _ _ _ Shared02.fact401 Shared02.fact230 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact104 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic33 _ _ _ Shared02.fact229 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact105 : SecondCountableTopology (sp4) :=
  propLogic55 _ _ _ Shared02.fact401 Shared02.fact230 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic36 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h248 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h243 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact105 fact106 h248
  exact h243
private theorem fact108 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic36 _ _ _ Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic55 _ _ _ Shared02.fact386 Shared02.fact222 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact110 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic55 _ _ _ Shared02.fact379 Shared02.fact218 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact111 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic55 _ _ _ Shared02.fact421 Shared02.fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic55 _ _ _ Shared02.fact373 Shared02.fact214 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact113 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic55 _ _ _ Shared02.fact403 Shared02.fact231 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact114 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h263 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h263
  have h264 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h264
  have _h262 : Nonempty (ℝ × ℝ) := inferInstance
  have _h265 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact115 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h269 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h269
  have h270 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h270
  have _h268 : Nonempty (ℝ × ℝ) := inferInstance
  have _h271 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact116 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact117 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact114 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact118 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact413 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact121 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact407 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact122 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact416 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact123 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact124 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact125 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact392 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact127 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact115 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact128 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact129 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared01.fact111 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact130 : RegularSpace (ℝ × ℝ) :=
  propLogic76 _ _ Shared03.fact264 Shared03.fact264 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact131 : RegularSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ fact130 Shared02.fact94 («conditional_rule.sum-regular» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact132 : WeaklyLocallyCompactSpace (ℝ × ℝ) :=
  propLogic76 _ _ Shared03.fact275 Shared03.fact275 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact133 : WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ fact132 Shared02.fact95 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact134 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact131 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact135 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared01.fact159 Shared02.fact100 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic49 _ _ _ Shared01.fact136 Shared02.fact84 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h319 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h319
  have h320 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h320
  have _h318 : Nonempty (ℝ × ℝ) := inferInstance
  have _h321 : Nonempty (ℕ → Bool) := inferInstance
  propLogic196 _ _ _ Shared01.fact142 Shared02.fact97 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact138 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact140 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic26 _ _ _ Shared02.fact375 Shared02.fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact142 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact143 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact401 Shared02.fact74 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := by
  have h336 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
  have h331 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) fact143 fact144 h336
  exact h331
private theorem fact146 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic36 _ _ _ Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact147 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact386 Shared02.fact89 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact148 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact379 Shared02.fact87 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact149 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact421 Shared02.fact120 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact373 Shared02.fact57 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact151 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic55 _ _ _ Shared02.fact403 Shared02.fact111 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(PreconnectedSpace (sp1)) :=
  have h352 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h352
  have h351 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h352
    exact (inferInstance))
  let : Nonempty ℕ := h351
  have _h350 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h353 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact153 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h358 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h358
  have h357 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h358
    exact (inferInstance))
  let : Nonempty ℕ := h357
  have _h356 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h359 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact154 : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_locallyConnected
private theorem fact155 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic99 _ _ _ fact154 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact156 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact152 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact157 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared03.fact125 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact158 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact159 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ fact6 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact160 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ fact8 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ fact10 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ fact12 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ _ Shared03.fact112 fact12 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ fact163 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact165 : ¬(DiscreteTopology TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact154 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact166 : ¬(DiscreteTopology (sp1)) :=
  propLogic99 _ _ _ fact165 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ fact16 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact168 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact153 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact170 : ¬(CompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact350 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact171 : RegularSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact404 Shared03.fact119 («conditional_rule.sum-regular» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact172 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact426 Shared03.fact113 («conditional_rule.sum-weakly-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact173 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact174 : SigmaCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact416 Shared03.fact122 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact175 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ fact24 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact176 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic108 _ _ _ Shared03.fact126 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h408 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h408
  have h407 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h408
    exact (inferInstance))
  let : Nonempty ℕ := h407
  have _h406 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h409 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic171 _ _ _ _ _ Shared03.fact417 fact8 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact179 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic172 _ _ _ _ _ _ _ Shared03.fact411 Shared03.fact118 Shared03.fact405 Shared03.fact378 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact180 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact181 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_rigid
private theorem fact182 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ fact181 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact183 : SecondCountableTopology (sp1) :=
  propLogic96 _ _ _ Shared03.fact411 Shared03.fact118 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact184 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ fact35 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h424 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h419 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact183 fact184 h424
  exact h419
private theorem fact186 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact121 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact187 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact188 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact115 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact189 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact425 Shared03.fact128 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact190 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact369 Shared03.fact114 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact191 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared03.fact413 Shared03.fact127 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact192 : ¬(PreconnectedSpace (sp5)) :=
  have h440 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h440
  have h441 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h441
  have h439 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h439
  have _h438 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h443 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h443
  have _h442 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h443
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h448 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h448
  have h449 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h449
  have h447 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h447
  have _h446 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h451 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h451
  have _h450 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h451
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact194 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact116 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact192 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact196 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic97 _ _ _ fact118 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact196 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact120 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact199 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ fact121 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact200 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic97 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ fact123 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic97 _ _ _ fact124 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact203 : ¬(DiscreteTopology (sp5)) :=
  propLogic97 _ _ _ fact125 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic97 _ _ _ fact126 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact205 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact193 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact206 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact207 : ¬(CompactSpace (sp5)) :=
  propLogic97 _ _ _ fact129 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact208 : RegularSpace (sp5) :=
  propLogic96 _ _ _ fact131 Shared02.fact93 («conditional_rule.sum-regular» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact209 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic96 _ _ _ fact133 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact210 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact208 fact209 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact211 : SigmaCompactSpace (sp5) :=
  propLogic96 _ _ _ fact135 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact213 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h496 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h496
  have h497 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h497
  have h495 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h495
  have _h494 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h499 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h499
  have _h498 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h499
    exact (inferInstance))
  propLogic113 _ _ _ fact116 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact214 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact216 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic1 _ _ _ fact140 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact217 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact215 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact218 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact219 : SecondCountableTopology (sp5) :=
  propLogic96 _ _ _ fact143 Shared02.fact73 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic97 _ _ _ fact144 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h514 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h509 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact219 fact220 h514
  exact h509
private theorem fact222 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic97 _ _ _ fact146 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact223 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ fact147 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic96 _ _ _ fact148 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ fact149 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic96 _ _ _ fact150 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact227 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic96 _ _ _ fact151 Shared02.fact110 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact228 : ¬(Subsingleton TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact229 : ¬(PreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic197 _ _ _ _ Shared03.fact124 Shared03.fact126 fact228 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolCompactum)))
private theorem fact230 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact231 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic19 _ _ _ Shared03.fact123 fact6 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact233 : ¬(ContractibleSpace TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact230 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact235 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic11 _ _ _ Shared03.fact126 fact165 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact235 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PolCompactum)))
private theorem fact237 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum) :=
  propLogic14 _ _ fact236 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := by
  have h548 : (SecondCountableTopology TopologyByExample.PolCompactum) → (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) := by
    clear * - 
    let X : Type _ := TopologyByExample.PolCompactum
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.PolCompactum := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
  have h547 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) (SecondCountableTopology TopologyByExample.PolCompactum) Shared03.fact118 fact35 h548
  exact h547
private theorem fact239 : ¬(PreconnectedSpace (sp2)) :=
  have _h550 : Nonempty (ℕ → ℕ) := inferInstance
  have _h551 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact240 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h554 : Nonempty (ℕ → ℕ) := inferInstance
  have _h555 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact241 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact242 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact239 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact243 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic41 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact244 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact245 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact51 Shared02.fact326 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact247 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact48 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact250 : ¬(DiscreteTopology (sp2)) :=
  propLogic36 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact251 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact321 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact240 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact253 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact239 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact254 : ¬(CompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic14 _ _ fact255 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact257 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact49 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact258 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic41 _ _ _ Shared01.fact198 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic49 _ _ _ Shared02.fact43 Shared02.fact311 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact260 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h596 : Nonempty (ℕ → ℕ) := inferInstance
  have _h597 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact41 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact261 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact260 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact262 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h602 : Nonempty (ℕ → ℕ) := inferInstance
  have _h603 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact18 Shared02.fact324 Shared02.fact41 Shared01.fact180 Shared01.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact263 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact261 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact264 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact265 : SecondCountableTopology (sp2) :=
  propLogic55 _ _ _ Shared02.fact25 Shared02.fact323 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact266 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic41 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h614 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h609 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact265 fact266 h614
  exact h609
private theorem fact268 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact27 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact33 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact23 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact52 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact5 Shared02.fact306 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact273 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact18 Shared02.fact324 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : ¬(PreconnectedSpace (sp0)) :=
  have _h628 : Nonempty (ℕ → Bool) := inferInstance
  have _h629 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact275 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h632 : Nonempty (ℕ → Bool) := inferInstance
  have _h633 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic36 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact277 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact274 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact278 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic41 _ _ _ Shared02.fact319 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact279 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact320 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact206 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic41 _ _ _ Shared01.fact208 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic36 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : ¬(DiscreteTopology (sp0)) :=
  propLogic36 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact285 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact275 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact286 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact287 : CompactSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact62 Shared02.fact304 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact288 : SigmaCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact100 Shared01.fact197 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h662 : Nonempty (ℕ → Bool) := inferInstance
  have _h663 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact113 Shared01.fact180 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact290 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h668 : Nonempty (ℕ → Bool) := inferInstance
  have _h669 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact111 Shared02.fact324 Shared02.fact113 Shared01.fact180 Shared01.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact290 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic51 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ Shared02.fact62 Shared02.fact304 Shared01.fact195 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact295 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic41 _ _ _ Shared01.fact190 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact88 Shared01.fact186 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact89 Shared01.fact187 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact87 Shared01.fact188 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact299 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic55 _ _ _ Shared02.fact120 Shared01.fact207 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h689 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h689
  have h690 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h690
  have _h688 : Nonempty (ℝ × ℝ) := inferInstance
  have _h691 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact301 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h695 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h695
  have h696 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h696
  have _h694 : Nonempty (ℝ × ℝ) := inferInstance
  have _h697 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact302 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic55 _ _ _ Shared01.fact142 Shared03.fact297 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact300 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact304 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact305 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact306 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact413 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact307 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact407 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact308 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact416 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact309 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared01.fact151 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact311 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared01.fact128 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact312 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact392 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact313 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact301 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact314 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact300 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact315 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared01.fact111 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact316 : ¬(WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic41 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact317 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact316 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact318 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic41 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact319 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared01.fact144 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact320 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic49 _ _ _ Shared01.fact136 Shared03.fact293 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact321 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h739 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h739
  have h740 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h740
  have _h738 : Nonempty (ℝ × ℝ) := inferInstance
  have _h741 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic123 _ _ _ Shared01.fact139 Shared03.fact292 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact322 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact323 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic26 _ _ _ Shared02.fact375 Shared03.fact282 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact324 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact322 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact325 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ Shared01.fact148 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact326 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic55 _ _ _ Shared02.fact401 Shared03.fact283 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact327 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h756 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h751 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) fact326 fact327 h756
  exact h751
private theorem fact329 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic36 _ _ _ Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact330 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic41 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact331 : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic41 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact332 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic41 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact333 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic55 _ _ _ Shared02.fact373 Shared03.fact278 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact334 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic55 _ _ _ Shared02.fact403 Shared03.fact303 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact335 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h771 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h771
  have _h770 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h771
    exact (inferInstance))
  have h773 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h773
  have h774 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h774
  have _h772 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic97 _ _ _ Shared02.fact66 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact336 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h778 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h778
  have _h777 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h778
    exact (inferInstance))
  have h780 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h780
  have h781 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h781
  have _h779 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic97 _ _ _ Shared02.fact68 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact337 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact134 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact338 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic7 _ _ Shared01.fact128 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic125 _ _ _ Shared02.fact65 fact338 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact340 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact341 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h793 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h793
  have _h792 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h793
    exact (inferInstance))
  have h795 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h795
  have h796 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h796
  have _h794 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared02.fact413 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact342 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h800 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h800
  have _h799 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h800
    exact (inferInstance))
  have h802 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h802
  have h803 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h803
  have _h801 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared02.fact407 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact343 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have h807 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h807
  have _h806 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h807
    exact (inferInstance))
  have h809 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h809
  have h810 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h810
  have _h808 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared02.fact416 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact344 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have h814 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h814
  have _h813 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h814
    exact (inferInstance))
  have h816 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h816
  have h817 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h817
  have _h815 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared02.fact428 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have h821 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h821
  have _h820 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h821
    exact (inferInstance))
  have h823 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h823
  have h824 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h824
  have _h822 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared01.fact151 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact346 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have h828 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h828
  have _h827 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h828
    exact (inferInstance))
  propLogic32 _ _ Shared01.fact128 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact347 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have h832 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h832
  have _h831 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h832
    exact (inferInstance))
  have h834 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h834
  have h835 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h835
  have _h833 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic112 _ _ _ Shared02.fact392 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact348 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact137 Shared01.fact159 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact349 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact93 fact130 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact350 : T1Space (ℝ × ℝ) :=
  propLogic76 _ _ Shared03.fact270 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact351 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact77 fact350 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact352 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have h848 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h848
  have _h847 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h848
    exact (inferInstance))
  have h850 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h850
  have h851 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h851
  have _h849 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic112 _ _ _ Shared02.fact381 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact353 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic105 _ _ _ _ _ fact348 fact349 fact351 fact352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact354 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic97 _ _ _ Shared02.fact125 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact355 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic126 _ _ _ Shared02.fact90 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact356 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have h860 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h860
  have _h859 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h860
    exact (inferInstance))
  have h862 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h862
  have h863 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h863
  have _h861 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic99 _ _ _ Shared01.fact111 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact357 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact133 Shared01.fact139 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact358 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic98 _ _ _ Shared02.fact135 Shared01.fact144 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact359 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic99 _ _ _ Shared01.fact136 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact360 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact81 Shared01.fact137 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact361 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact80 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact362 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic224 _ _ _ _ _ Shared02.fact55 Shared02.fact375 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact363 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact79 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact364 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have h881 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h881
  have _h880 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h881
    exact (inferInstance))
  have h883 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h883
  have h884 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h884
  have _h882 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic126 _ _ _ Shared02.fact136 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact365 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact73 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact366 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have h891 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h891
  have _h890 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h891
    exact (inferInstance))
  have h893 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h893
  have h894 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h894
  have _h892 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic112 _ _ _ Shared02.fact384 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h896 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * - 
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h886 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact365 fact366 h896
  exact h886
private theorem fact368 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic225 _ _ _ _ _ _ _ _ Shared02.fact55 Shared02.fact386 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact369 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact127 Shared02.fact379 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact370 : CompletelyNormalSpace ((Bool) × (ℝ × ℝ)) :=
  have h904 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h904
  have _h903 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h904
    exact (inferInstance))
  propLogic42 _ _ _ Shared02.fact55 Shared02.fact420 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact371 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic12 _ _ _ _ fact365 fact370 fact369 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact56 Shared02.fact373 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact373 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared02.fact110 Shared02.fact403 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact374 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h913 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h913
  have h914 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h914
  have _h912 : Nonempty (ℝ × ℝ) := inferInstance
  have h916 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h916
  have _h915 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h916
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact375 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h920 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h920
  have h921 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h921
  have _h919 : Nonempty (ℝ × ℝ) := inferInstance
  have h923 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h923
  have _h922 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h923
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact376 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared01.fact142 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact377 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact374 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact378 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact379 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact378 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact380 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact413 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact381 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact407 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact382 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact416 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact383 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact384 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared01.fact151 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact385 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared01.fact128 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact386 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact392 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact387 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact375 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact388 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact389 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared01.fact111 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact390 : RegularSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ fact130 Shared02.fact93 («conditional_rule.sum-regular» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact391 : WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ fact132 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact392 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact393 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared01.fact159 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact394 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic41 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact395 : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact396 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h967 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h967
  have h968 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h968
  have _h966 : Nonempty (ℝ × ℝ) := inferInstance
  have h970 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h970
  have _h969 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h970
    exact (inferInstance))
  propLogic135 _ _ _ _ _ Shared02.fact407 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact396 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact398 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic26 _ _ _ Shared02.fact375 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact399 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact397 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact400 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic33 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact401 : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact401 Shared02.fact73 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact402 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h985 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
  have h980 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) fact401 fact402 h985
  exact h980
private theorem fact404 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic36 _ _ _ Shared02.fact381 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact405 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact386 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact406 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact379 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact407 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact421 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact373 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact409 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic55 _ _ _ Shared02.fact403 Shared02.fact110 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
-- 0000000000000000000100000000001: sum(baire-space, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact0, fact1, fact2, fact3, fact5, fact7, fact9, fact11, fact13, fact14, fact15, fact17, fact4, fact18, fact19, fact20, fact22, fact23, fact25, fact26, fact27, fact28, fact31, fact32, fact33, fact37, fact36, fact38, fact39, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  Core.mk_realises 1074266112 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_false fact4) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact37) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact42, fact43⟩, realises7⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact44, fact45, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact48, fact57, fact58, fact59, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact72, fact71, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact48) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact71) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact77, fact78⟩, realises12⟩
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact79, fact80, fact81, fact82, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact83, fact92, fact93, fact94, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact107, fact106, fact108, fact109, fact110, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact83) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact107) (dec_false fact106) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact112, fact113⟩, realises22⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact114, fact115, fact116, fact117, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact118, fact127, fact128, fact129, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact145, fact144, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact118) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact145) (dec_false fact144) (dec_false fact146) (dec_true fact147) (dec_true fact148) (dec_true fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact150, fact151⟩, realises28⟩
-- 0000000000000000110100000000001: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact152, fact153, fact155, fact156, fact158, fact159, fact160, fact161, fact162, fact164, fact166, fact167, fact157, fact168, fact169, fact170, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact182, fact185, fact184, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  Core.mk_realises 1074462720 (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact157) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_false fact185) (dec_false fact184) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact190, fact191⟩, realises30⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact192, fact193, fact194, fact195, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact196, fact205, fact206, fact207, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact221, fact220, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact196) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact221) (dec_false fact220) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact226, fact227⟩, realises35⟩
-- 0000000000000001110100000000001: pol-compactum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(LocallyConnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallySeparatedSpace TopologyByExample.PolCompactum)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum)) ∧ (¬(DiscreteTopology TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum)) ∧ (¬(ContractibleSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum)) ∧ (CompactSpace TopologyByExample.PolCompactum) ∧ (LocallyCompactSpace TopologyByExample.PolCompactum) ∧ (SigmaCompactSpace TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum)) ∧ (¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum) := ⟨fact229, fact230, fact154, fact231, fact232, fact6, fact8, fact10, fact12, fact163, fact165, fact16, Shared03.fact125, fact233, fact234, Shared03.fact111, fact29, Shared03.fact122, fact24, Shared03.fact126, fact235, fact236, fact30, fact237, fact181, fact238, fact35, Shared03.fact121, Shared03.fact120, Shared03.fact115, Shared03.fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.PolCompactum) = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  Core.mk_realises 1074495488 (dec_false fact229) (dec_false fact230) (dec_false fact154) (dec_false fact231) (dec_false fact232) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact163) (dec_false fact165) (dec_false fact16) (dec_false Shared03.fact125) (dec_false fact233) (dec_false fact234) (dec_true Shared03.fact111) (dec_true fact29) (dec_true Shared03.fact122) (dec_false fact24) (dec_true Shared03.fact126) (dec_false fact235) (dec_false fact236) (dec_false fact30) (dec_false fact237) (dec_false fact181) (dec_false fact238) (dec_false fact35) (dec_false Shared03.fact121) (dec_false Shared03.fact120) (dec_false Shared03.fact115) (dec_true Shared03.fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolCompactum), inferInstance, ⟨Shared03.fact114, Shared03.fact127⟩, realises43⟩
-- 0000010000000000000000000001111: sum(baire-space, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact239, fact240, fact241, fact242, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact243, fact252, fact253, fact254, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact267, fact266, fact268, fact269, fact270, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  Core.mk_realises 2013265952 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact243) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact267) (dec_false fact266) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact272, fact273⟩, realises69⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact274, fact275, fact276, fact277, fact279, Shared02.fact327, fact280, fact281, fact282, fact283, fact284, Shared02.fact322, fact278, fact285, fact286, fact287, Shared02.fact316, fact288, Shared02.fact317, Shared02.fact312, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_true Shared02.fact327) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false Shared02.fact322) (dec_false fact278) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true Shared02.fact316) (dec_true fact288) (dec_false Shared02.fact317) (dec_false Shared02.fact312) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared02.fact307, Shared02.fact325⟩, realises76⟩
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨fact300, fact301, fact302, fact303, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact304, fact313, fact314, fact315, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact328, fact327, fact329, fact330, fact331, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact304) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact328) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact333, fact334⟩, realises104⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact335, fact336, fact337, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact353, fact354, fact355, fact356, fact357, fact348, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact367, fact366, fact352, fact368, fact369, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact348) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact367) (dec_false fact366) (dec_false fact352) (dec_true fact368) (dec_true fact369) (dec_true fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact372, fact373⟩, realises118⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨fact374, fact375, fact376, fact377, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact378, fact387, fact388, fact389, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact403, fact402, fact404, fact405, fact406, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact378) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact392) (dec_true fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact403) (dec_false fact402) (dec_false fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨fact408, fact409⟩, realises123⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
