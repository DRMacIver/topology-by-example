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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
private theorem fact0 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have _h2 : Nonempty (ℝ × ℝ) := inferInstance
  have _h5 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h9
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have _h8 : Nonempty (ℝ × ℝ) := inferInstance
  have _h11 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact2 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ Shared00.fact210 Shared01.fact251 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact412 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact7 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact410 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact8 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact414 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared00.fact219 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared00.fact196 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact15 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared00.fact179 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact16 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic65 _ _ _ Shared01.fact246 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact17 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic65 _ _ _ Shared01.fact258 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared00.fact212 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic70 _ _ _ Shared00.fact204 Shared01.fact244 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h51 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h51
  have h52 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h52
  have _h50 : Nonempty (ℝ × ℝ) := inferInstance
  have _h53 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic130 _ _ _ Shared00.fact207 Shared01.fact243 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact22 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic33 _ _ _ Shared03.fact365 Shared01.fact223 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact24 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic66 _ _ _ Shared00.fact216 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact25 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ Shared03.fact404 Shared01.fact229 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact382 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h68 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h63 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) fact25 fact26 h68
  exact h63
private theorem fact28 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact29 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic65 _ _ _ Shared01.fact236 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact30 : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic65 _ _ _ Shared01.fact231 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact31 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic65 _ _ _ Shared01.fact230 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact32 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ Shared03.fact361 Shared01.fact218 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact33 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ Shared03.fact406 Shared01.fact257 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact34 : ¬(PreconnectedSpace (sp3)) :=
  have _h82 : Nonempty (ℕ → ℕ) := inferInstance
  have _h83 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact35 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h86 : Nonempty (ℕ → ℕ) := inferInstance
  have _h87 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact36 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact398 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact37 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact38 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic65 _ _ _ Shared00.fact252 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact39 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact40 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_totallyPathDisconnected
private theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic65 _ _ _ fact40 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact42 : ¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact43 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic65 _ _ _ fact42 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact44 : ¬(TotallySeparatedSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact45 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic65 _ _ _ fact44 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact46 : ¬(ZeroDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ Shared00.fact242 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic65 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact402 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact49 : ¬(DiscreteTopology (sp3)) :=
  propLogic69 _ _ _ Shared03.fact380 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact50 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact51 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic65 _ _ _ fact50 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact52 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact53 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact34 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact54 : ¬(CompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact55 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact395 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact56 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic69 _ _ _ Shared03.fact408 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact57 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum) :=
  propLogic34 _ _ Shared00.fact253 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact58 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic65 _ _ _ fact57 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact59 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic82 _ _ _ Shared00.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h136 : Nonempty (ℕ → ℕ) := inferInstance
  have _h137 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic160 _ _ _ _ _ Shared02.fact42 fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact62 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ Shared00.fact246 Shared00.fact240 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
private theorem fact64 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared03.fact368 Shared00.fact254 Shared03.fact371 fact62 fact63 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact67 : SecondCountableTopology (sp3) :=
  propLogic79 _ _ _ Shared03.fact387 Shared00.fact245 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact68 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) :=
  propLogic5 _ _ Shared00.fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact69 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic65 _ _ _ fact68 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h156 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h149 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact67 fact69 h156
  exact h149
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact248 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact72 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact247 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact73 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic65 _ _ _ Shared00.fact242 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact74 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact423 Shared00.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact363 Shared00.fact241 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact368 Shared00.fact254 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact77 : ¬(PreconnectedSpace (sp1)) :=
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  have h171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
  let : Nonempty ℕ := h171
  have _h170 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h173 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact78 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h178 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h178
  have h177 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h178
    exact (inferInstance))
  let : Nonempty ℕ := h177
  have _h176 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h179 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact79 : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_locallyConnected
private theorem fact80 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact79 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact82 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic83 _ _ _ Shared00.fact252 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact42 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ fact44 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum) :=
  propLogic23 _ _ _ Shared00.fact239 fact46 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact89 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic83 _ _ _ fact88 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact90 : ¬(DiscreteTopology TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact91 : ¬(DiscreteTopology (sp1)) :=
  propLogic83 _ _ _ fact90 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact92 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic83 _ _ _ fact50 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact93 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact95 : ¬(CompactSpace (sp1)) :=
  propLogic85 _ _ _ Shared01.fact369 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact96 : LocallyCompactSpace (sp1) :=
  propLogic84 _ _ _ Shared01.fact377 fact62 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact97 : SigmaCompactSpace (sp1) :=
  propLogic84 _ _ _ Shared01.fact386 Shared00.fact249 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic83 _ _ _ fact57 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact99 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic86 _ _ _ Shared00.fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h224 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h224
  have h223 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h224
    exact (inferInstance))
  let : Nonempty ℕ := h223
  have _h222 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  have _h225 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  propLogic177 _ _ _ _ _ Shared01.fact387 fact42 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic178 _ _ _ _ _ _ _ Shared01.fact384 Shared00.fact245 Shared01.fact383 Shared01.fact373 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact104 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_rigid
private theorem fact105 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic114 _ _ _ fact104 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact106 : SecondCountableTopology (sp1) :=
  propLogic84 _ _ _ Shared01.fact384 Shared00.fact245 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact107 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic83 _ _ _ fact68 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h240 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h235 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact106 fact107 h240
  exact h235
private theorem fact109 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic83 _ _ _ Shared00.fact248 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact110 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared00.fact247 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact111 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic83 _ _ _ Shared00.fact242 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact112 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic84 _ _ _ Shared01.fact390 Shared00.fact255 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic84 _ _ _ Shared01.fact370 Shared00.fact241 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic84 _ _ _ Shared01.fact385 Shared00.fact254 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact115 : ¬(Subsingleton TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact116 : ¬(PreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic201 _ _ _ _ Shared00.fact251 Shared00.fact253 fact115 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolCompactum)))
private theorem fact117 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic31 _ _ _ Shared00.fact250 fact40 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact120 : ¬(ContractibleSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact121 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact122 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic25 _ _ _ Shared00.fact253 fact90 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PolCompactum)))
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := by
  have h274 : (SecondCountableTopology TopologyByExample.PolCompactum) → (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) := by
    clear * - 
    let X : Type _ := TopologyByExample.PolCompactum
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.PolCompactum := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
  have h273 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) (SecondCountableTopology TopologyByExample.PolCompactum) Shared00.fact245 fact68 h274
  exact h273
private theorem fact126 : ¬(PreconnectedSpace (sp4)) :=
  have h277 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h277
  have h278 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h278
  have _h276 : Nonempty (ℝ × ℝ) := inferInstance
  have _h279 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact127 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h283 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h283
  have h284 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h284
  have _h282 : Nonempty (ℝ × ℝ) := inferInstance
  have _h285 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact128 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic65 _ _ _ Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact129 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact130 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact131 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact412 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact133 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact410 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact414 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact136 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic69 _ _ _ Shared00.fact219 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact137 : ¬(DiscreteTopology (sp4)) :=
  propLogic65 _ _ _ Shared02.fact129 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact138 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact139 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact140 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact141 : ¬(CompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact153 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact142 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact170 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact143 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared00.fact227 Shared03.fact161 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact195 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact145 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic82 _ _ _ Shared02.fact133 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h325 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h325
  have h326 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h326
  have _h324 : Nonempty (ℝ × ℝ) := inferInstance
  have _h327 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic202 _ _ _ Shared00.fact210 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact148 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic168 _ _ _ _ _ _ _ Shared03.fact404 Shared03.fact165 Shared03.fact147 Shared02.fact129 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact150 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic68 _ _ _ Shared02.fact137 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact151 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared03.fact404 Shared03.fact165 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic69 _ _ _ Shared03.fact382 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h342 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h337 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact151 fact152 h342
  exact h337
private theorem fact154 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact155 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact384 Shared02.fact130 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact156 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact374 Shared03.fact176 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact157 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact419 Shared02.fact146 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact158 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact361 Shared03.fact149 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact406 Shared03.fact202 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact160 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h357 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h357
  have h358 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h358
  have _h356 : Nonempty (ℝ × ℝ) := inferInstance
  have _h359 : Nonempty (ℕ → Bool) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h363 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h363
  have h364 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h364
  have _h362 : Nonempty (ℝ × ℝ) := inferInstance
  have _h365 : Nonempty (ℕ → Bool) := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact163 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact164 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact165 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact166 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact412 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact167 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact410 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact168 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact414 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact169 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared03.fact199 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact171 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact172 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact173 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact174 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact175 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared00.fact179 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact176 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared00.fact207 Shared03.fact300 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact177 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared00.fact227 Shared03.fact159 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact178 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared03.fact194 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact179 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic70 _ _ _ Shared00.fact204 Shared03.fact188 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact180 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h405 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h405
  have h406 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h406
  have _h404 : Nonempty (ℝ × ℝ) := inferInstance
  have _h407 : Nonempty (ℕ → Bool) := inferInstance
  propLogic202 _ _ _ Shared00.fact210 Shared03.fact190 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact182 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic33 _ _ _ Shared03.fact365 Shared03.fact313 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact183 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact184 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic68 _ _ _ Shared03.fact197 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact185 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact404 Shared03.fact163 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact186 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact382 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := by
  have h422 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
  have h417 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) fact185 fact186 h422
  exact h417
private theorem fact188 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact189 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact384 Shared03.fact327 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact190 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact374 Shared03.fact174 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact191 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact419 Shared03.fact354 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact192 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact361 Shared03.fact145 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact193 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ Shared03.fact406 Shared03.fact201 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact194 : ¬(PreconnectedSpace (sp6)) :=
  have h438 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h438
  have h439 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h439
  have h437 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h437
  have _h436 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h441 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h441
  have _h440 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h441
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h446 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h446
  have h447 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h447
  have h445 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h445
  have _h444 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h449 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h449
  have _h448 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h449
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact196 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact399 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact198 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic85 _ _ _ Shared03.fact393 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact200 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact413 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact201 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact411 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact202 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact415 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact203 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact426 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact403 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact205 : ¬(DiscreteTopology (sp6)) :=
  propLogic85 _ _ _ Shared03.fact381 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact401 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact207 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact208 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact209 : ¬(CompactSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact360 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact210 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact396 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact211 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact409 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact213 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic86 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h490 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h490
  have h491 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h491
  have h489 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h489
  have _h488 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h493 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h493
  have _h492 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h493
    exact (inferInstance))
  propLogic120 _ _ _ Shared03.fact399 Shared03.fact129 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact216 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic13 _ _ _ Shared03.fact373 Shared03.fact116 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact217 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact218 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic114 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact219 : SecondCountableTopology (sp6) :=
  propLogic84 _ _ _ Shared03.fact405 Shared03.fact135 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact220 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic85 _ _ _ Shared03.fact383 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h508 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h503 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact219 fact220 h508
  exact h503
private theorem fact222 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic85 _ _ _ Shared03.fact378 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact223 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact391 Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact224 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact376 Shared03.fact118 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact424 Shared03.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact364 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact227 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact407 Shared03.fact136 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact228 : ¬(PreconnectedSpace (sp5)) :=
  have h524 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h524
  have h525 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h525
  have h523 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h523
  have _h522 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h527 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h527
  have _h526 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h527
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact229 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h532 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h532
  have h533 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h533
  have h531 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h531
  have _h530 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h535 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h535
  have _h534 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h535
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact230 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic85 _ _ _ fact162 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact228 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact232 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic85 _ _ _ fact164 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact232 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact234 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic85 _ _ _ fact166 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact235 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic85 _ _ _ fact167 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact236 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic85 _ _ _ fact168 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic85 _ _ _ fact169 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic85 _ _ _ fact170 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact239 : ¬(DiscreteTopology (sp5)) :=
  propLogic85 _ _ _ fact171 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic85 _ _ _ fact172 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact241 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact242 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact243 : ¬(CompactSpace (sp5)) :=
  propLogic85 _ _ _ fact175 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact244 : LocallyCompactSpace (sp5) :=
  propLogic84 _ _ _ fact176 Shared03.fact128 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact245 : SigmaCompactSpace (sp5) :=
  propLogic84 _ _ _ fact177 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact246 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact247 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic86 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h576 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h576
  have h577 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h577
  have h575 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h575
  have _h574 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h579 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h579
  have _h578 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h579
    exact (inferInstance))
  propLogic120 _ _ _ fact162 Shared03.fact129 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact250 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic13 _ _ _ fact182 Shared03.fact116 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact249 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic114 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact253 : SecondCountableTopology (sp5) :=
  propLogic84 _ _ _ fact185 Shared03.fact135 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic85 _ _ _ fact186 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h594 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h589 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact253 fact254 h594
  exact h589
private theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic85 _ _ _ fact188 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact257 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic84 _ _ _ fact189 Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact258 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic84 _ _ _ fact190 Shared03.fact118 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact259 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic84 _ _ _ fact191 Shared03.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic84 _ _ _ fact192 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact261 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic84 _ _ _ fact193 Shared03.fact136 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact262 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h609 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h609
  have h610 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h610
  have _h608 : Nonempty (ℝ × ℝ) := inferInstance
  have h612 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h612
  have _h611 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h612
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h616 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h616
  have h617 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h617
  have _h615 : Nonempty (ℝ × ℝ) := inferInstance
  have h619 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h619
  have _h618 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h619
    exact (inferInstance))
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact264 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact210 Shared03.fact129 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact266 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact268 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact412 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact269 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact410 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact270 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact414 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact271 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact425 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact219 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact273 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact196 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact274 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact400 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact275 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact276 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact262 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact277 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared00.fact179 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact278 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact207 Shared03.fact128 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact279 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact227 Shared03.fact137 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact280 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic65 _ _ _ Shared03.fact130 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact281 : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic82 _ _ _ Shared03.fact124 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact282 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h659 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h659
  have h660 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h660
  have _h658 : Nonempty (ℝ × ℝ) := inferInstance
  have h662 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h662
  have _h661 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h662
    exact (inferInstance))
  propLogic139 _ _ _ _ _ Shared03.fact410 Shared03.fact131 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact283 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact284 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic33 _ _ _ Shared03.fact365 Shared03.fact116 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact286 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic68 _ _ _ Shared03.fact134 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact287 : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact404 Shared03.fact135 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact288 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact382 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h677 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
  have h672 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) fact287 fact288 h677
  exact h672
private theorem fact290 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic69 _ _ _ Shared03.fact377 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact291 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact384 Shared03.fact120 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact292 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact374 Shared03.fact118 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact293 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact419 Shared03.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact361 Shared03.fact104 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact295 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared03.fact406 Shared03.fact136 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact296 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h692 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h692
  have _h691 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h692
    exact (inferInstance))
  have h694 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h694
  have h695 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h695
  have _h693 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic85 _ _ _ Shared03.fact112 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact297 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h699 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h699
  have _h698 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h699
    exact (inferInstance))
  have h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h701
  have h702 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h702
  have _h700 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic85 _ _ _ Shared03.fact113 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact298 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact129 Shared00.fact210 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact299 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic5 _ _ Shared00.fact196 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact300 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic111 _ _ _ Shared03.fact111 fact299 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact301 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact302 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h714 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h714
  have _h713 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h714
    exact (inferInstance))
  have h716 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h716
  have h717 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h717
  have _h715 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared03.fact412 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact303 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h721 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h721
  have _h720 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h721
    exact (inferInstance))
  have h723 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h723
  have h724 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h724
  have _h722 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared03.fact410 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact304 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have h728 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h728
  have _h727 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h728
    exact (inferInstance))
  have h730 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h730
  have h731 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h731
  have _h729 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared03.fact414 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact305 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have h735 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h735
  have _h734 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h735
    exact (inferInstance))
  have h737 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h737
  have h738 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h738
  have _h736 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared03.fact425 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact306 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have h742 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h742
  have _h741 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h742
    exact (inferInstance))
  have h744 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h744
  have h745 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h745
  have _h743 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared00.fact219 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact307 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have h749 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h749
  have _h748 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h749
    exact (inferInstance))
  propLogic67 _ _ Shared00.fact196 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact308 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have h753 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h753
  have _h752 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h753
    exact (inferInstance))
  have h755 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h755
  have h756 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h756
  have _h754 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic114 _ _ _ Shared03.fact400 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact309 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact137 Shared00.fact227 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact310 : RegularSpace (ℝ × ℝ) :=
  propLogic37 _ _ Shared03.fact284 Shared03.fact284 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact311 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact133 fact310 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact312 : T1Space (ℝ × ℝ) :=
  propLogic37 _ _ Shared03.fact290 Shared03.fact290 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact313 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact140 fact312 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact314 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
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
  propLogic114 _ _ _ Shared03.fact377 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact315 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic44 _ _ _ _ _ fact309 fact311 fact313 fact314 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact316 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic85 _ _ _ Shared03.fact114 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact317 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic112 _ _ _ Shared03.fact121 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact318 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have h783 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h783
  have _h782 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h783
    exact (inferInstance))
  have h785 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h785
  have h786 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h786
  have _h784 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic83 _ _ _ Shared00.fact179 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact319 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact128 Shared00.fact207 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact320 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic110 _ _ _ Shared03.fact130 Shared00.fact212 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact321 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic83 _ _ _ Shared00.fact204 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact322 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact126 Shared00.fact205 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact323 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact106 Shared00.fact177 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact324 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic233 _ _ _ _ _ Shared03.fact103 Shared03.fact365 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact325 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact100 Shared00.fact176 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact326 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have h804 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h804
  have _h803 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h804
    exact (inferInstance))
  have h806 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h806
  have h807 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h807
  have _h805 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic112 _ _ _ Shared03.fact134 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact327 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact135 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact328 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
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
  propLogic114 _ _ _ Shared03.fact382 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h819 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * - 
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h809 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact327 fact328 h819
  exact h809
private theorem fact330 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic234 _ _ _ _ _ _ _ _ Shared03.fact103 Shared03.fact384 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact331 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact118 Shared03.fact374 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact332 : CompletelyNormalSpace ((Bool) × (ℝ × ℝ)) :=
  have h827 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h827
  have _h826 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h827
    exact (inferInstance))
  propLogic97 _ _ _ Shared03.fact103 Shared03.fact418 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact333 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic19 _ _ _ _ fact327 fact332 fact331 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact334 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact104 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact335 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic13 _ _ _ Shared03.fact136 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact336 : ¬(PreconnectedSpace (sp2)) :=
  have _h835 : Nonempty (ℕ → ℕ) := inferInstance
  have _h836 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact337 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h839 : Nonempty (ℕ → ℕ) := inferInstance
  have _h840 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact398 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact340 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic65 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact342 : TopologyByExample.TotallyPathDisconnectedSpace (sp2) :=
  propLogic79 _ _ _ Shared02.fact55 Shared03.fact245 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact343 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact402 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : ¬(DiscreteTopology (sp2)) :=
  propLogic69 _ _ _ Shared03.fact380 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact242 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact337 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact350 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact336 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact351 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact359 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact352 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact395 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact408 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact354 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact240 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact355 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic70 _ _ _ Shared02.fact44 Shared03.fact236 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact356 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h879 : Nonempty (ℕ → ℕ) := inferInstance
  have _h880 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact42 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact358 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h885 : Nonempty (ℕ → ℕ) := inferInstance
  have _h886 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact368 Shared03.fact224 Shared02.fact42 Shared03.fact222 Shared03.fact227 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact360 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared03.fact387 Shared03.fact223 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact362 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic65 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h897 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h892 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact361 fact362 h897
  exact h892
private theorem fact364 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact389 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact365 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact390 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact366 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact375 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact423 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact368 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact363 Shared03.fact219 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact368 Shared03.fact224 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : ¬(PreconnectedSpace (sp0)) :=
  have _h911 : Nonempty (ℕ → Bool) := inferInstance
  have _h912 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact371 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h915 : Nonempty (ℕ → Bool) := inferInstance
  have _h916 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic80 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact190 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact373 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact374 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic65 _ _ _ Shared03.fact234 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact375 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact374 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact376 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic65 _ _ _ Shared03.fact241 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic65 _ _ _ Shared03.fact248 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic65 _ _ _ Shared03.fact250 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact199 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact380 : ¬(DiscreteTopology (sp0)) :=
  propLogic69 _ _ _ Shared03.fact184 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact382 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact370 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact383 : CompactSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact178 Shared03.fact212 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact384 : SigmaCompactSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact159 Shared03.fact239 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h945 : Nonempty (ℕ → Bool) := inferInstance
  have _h946 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact204 Shared03.fact222 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact385 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact387 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h951 : Nonempty (ℕ → Bool) := inferInstance
  have _h952 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact201 Shared03.fact224 Shared03.fact204 Shared03.fact222 Shared03.fact227 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact388 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact389 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact197 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic219 _ _ _ _ _ Shared03.fact178 Shared03.fact212 Shared03.fact237 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact391 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic65 _ _ _ Shared03.fact232 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact392 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact323 Shared03.fact228 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact393 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact327 Shared03.fact229 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact394 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact174 Shared03.fact230 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared03.fact354 Shared03.fact249 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact27, fact26, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false fact0) (dec_false fact1) (dec_true fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_false fact27) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact32, fact33⟩, realises36⟩
-- 0000000000000000000100000000001: sum(baire-space, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact34, fact35, fact36, fact37, fact39, fact41, fact43, fact45, fact47, fact48, fact49, fact51, fact38, fact52, fact53, fact54, fact55, fact56, fact58, fact59, fact60, fact61, fact64, fact65, fact66, fact70, fact69, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  Core.mk_realises 1074266112 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact38) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact70) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact75, fact76⟩, realises53⟩
-- 0000000000000000110100000000001: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact77, fact78, fact80, fact81, fact83, fact84, fact85, fact86, fact87, fact89, fact91, fact92, fact82, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact108, fact107, fact109, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  Core.mk_realises 1074462720 (dec_false fact77) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact82) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact108) (dec_false fact107) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact113, fact114⟩, realises55⟩
-- 0000000000000001110100000000001: pol-compactum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(PreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(LocallyConnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallySeparatedSpace TopologyByExample.PolCompactum)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum)) ∧ (¬(DiscreteTopology TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum)) ∧ (¬(ContractibleSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum)) ∧ (CompactSpace TopologyByExample.PolCompactum) ∧ (LocallyCompactSpace TopologyByExample.PolCompactum) ∧ (SigmaCompactSpace TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum)) ∧ (¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum) := ⟨fact116, fact117, fact79, fact118, fact119, fact40, fact42, fact44, fact46, fact88, fact90, fact50, Shared00.fact252, fact120, fact121, Shared00.fact238, fact62, Shared00.fact249, fact57, Shared00.fact253, fact122, fact123, fact63, fact124, fact104, fact125, fact68, Shared00.fact248, Shared00.fact247, Shared00.fact242, Shared00.fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.PolCompactum) = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  Core.mk_realises 1074495488 (dec_false fact116) (dec_false fact117) (dec_false fact79) (dec_false fact118) (dec_false fact119) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact88) (dec_false fact90) (dec_false fact50) (dec_false Shared00.fact252) (dec_false fact120) (dec_false fact121) (dec_true Shared00.fact238) (dec_true fact62) (dec_true Shared00.fact249) (dec_false fact57) (dec_true Shared00.fact253) (dec_false fact122) (dec_false fact123) (dec_false fact63) (dec_false fact124) (dec_false fact104) (dec_false fact125) (dec_false fact68) (dec_false Shared00.fact248) (dec_false Shared00.fact247) (dec_false Shared00.fact242) (dec_true Shared00.fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolCompactum), inferInstance, ⟨Shared00.fact241, Shared00.fact254⟩, realises56⟩
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact126, fact127, fact128, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact130, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact153, fact152, fact154, fact155, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact130) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact152) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact158, fact159⟩, realises80⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact160, fact161, fact162, fact163, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact164, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact187, fact186, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact164) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact187) (dec_false fact186) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact192, fact193⟩, realises87⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact194, fact195, fact196, fact197, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact198, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact221, fact220, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact198) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact221) (dec_false fact220) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact226, fact227⟩, realises89⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact228, fact229, fact230, fact231, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact232, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact255, fact254, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact232) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact255) (dec_false fact254) (dec_false fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact260, fact261⟩, realises90⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨fact262, fact263, fact264, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact266, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact289, fact288, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact266) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact289) (dec_false fact288) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨fact294, fact295⟩, realises91⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact296, fact297, fact298, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact315, fact316, fact317, fact318, fact319, fact309, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact329, fact328, fact314, fact330, fact331, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact309) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_false fact329) (dec_false fact328) (dec_false fact314) (dec_true fact330) (dec_true fact331) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact334, fact335⟩, realises96⟩
-- 0000010000000000000000000001111: sum(baire-space, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact336, fact337, fact338, fact339, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact340, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact363, fact362, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  Core.mk_realises 2013265952 (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact340) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact363) (dec_false fact362) (dec_true fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact368, fact369⟩, realises103⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact370, fact371, fact372, fact373, fact375, Shared03.fact305, fact376, fact377, fact378, fact379, fact380, Shared03.fact303, fact374, fact381, fact382, fact383, Shared03.fact301, fact384, Shared03.fact302, Shared03.fact297, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact375) (dec_true Shared03.fact305) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false Shared03.fact303) (dec_false fact374) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true Shared03.fact301) (dec_true fact384) (dec_false Shared03.fact302) (dec_false Shared03.fact297) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_true fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared03.fact296, Shared03.fact304⟩, realises116⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
