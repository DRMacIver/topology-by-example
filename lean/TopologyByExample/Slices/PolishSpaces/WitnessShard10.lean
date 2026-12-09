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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp0 := (OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp2 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp3 := (ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp4 := (ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp5 := (ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := ((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty ℝ := by
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (ℝ × ℝ) := by
  have h4 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h4
  have h5 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h5
  have h2 : Nonempty (ℝ × ℝ) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (ℕ → ℝ) := by
  have h7 : Nonempty (ℕ → ℝ) := inferInstance
  exact h7
private theorem fact3 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h6 : Nonempty (ℝ × ℝ) := condition1
  have _h8 : Nonempty (ℕ → ℝ) := condition2
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h11 : Nonempty (ℝ × ℝ) := condition1
  have _h12 : Nonempty (ℕ → ℝ) := condition2
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact5 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic56 _ _ _ Shared01.fact204 Shared02.fact274 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact227 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact231 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact213 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact190 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact208 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact16 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact18 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact173 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact19 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic33 _ _ _ Shared02.fact269 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic33 _ _ _ Shared02.fact281 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact206 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact22 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic45 _ _ _ Shared01.fact198 Shared02.fact267 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have _h51 : Nonempty (ℝ × ℝ) := condition1
  have _h52 : Nonempty (ℕ → ℝ) := condition2
  propLogic135 _ _ _ Shared01.fact201 Shared02.fact266 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic34 _ _ _ Shared01.fact180 Shared02.fact245 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic47 _ _ _ Shared01.fact210 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact28 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic56 _ _ _ Shared01.fact219 Shared02.fact251 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact29 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact191 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h67 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h62 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) fact28 fact29 h67
  exact h62
private theorem fact31 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic33 _ _ _ Shared02.fact258 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact33 : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic33 _ _ _ Shared02.fact253 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact34 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic33 _ _ _ Shared02.fact252 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic56 _ _ _ Shared01.fact175 Shared02.fact240 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact36 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic56 _ _ _ Shared01.fact220 Shared02.fact280 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty (ℕ → ℕ) := by
  have h81 : Nonempty (ℕ → ℕ) := inferInstance
  exact h81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.PolCompactum := by
  have h83 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h83
private theorem fact39 : ¬(PreconnectedSpace (sp4)) :=
  have _h82 : Nonempty (ℕ → ℕ) := condition37
  have _h84 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact40 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h87 : Nonempty (ℕ → ℕ) := condition37
  have _h88 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact41 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic40 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact42 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact43 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic33 _ _ _ Shared02.fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact44 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact45 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_totallyPathDisconnected
private theorem fact46 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic33 _ _ _ fact45 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact47 : ¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact48 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic33 _ _ _ fact47 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact49 : ¬(TotallySeparatedSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact50 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic33 _ _ _ fact49 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact51 : ¬(ZeroDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ Shared02.fact184 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic33 _ _ _ fact51 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact53 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic40 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact54 : ¬(DiscreteTopology (sp4)) :=
  propLogic40 _ _ _ Shared00.fact30 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact55 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact56 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic33 _ _ _ fact55 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact57 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact58 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact59 : ¬(CompactSpace (sp4)) :=
  propLogic40 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact60 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic40 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact61 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic40 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact62 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum) :=
  propLogic44 _ _ Shared02.fact195 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic33 _ _ _ fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact64 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic57 _ _ _ Shared02.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact65 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h137 : Nonempty (ℕ → ℕ) := condition37
  have _h138 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic165 _ _ _ _ _ Shared00.fact43 fact47 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact67 : LocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic10 _ _ _ Shared02.fact188 Shared02.fact182 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PolCompactum)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
private theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic156 _ _ _ _ _ _ _ _ _ _ Shared00.fact19 Shared02.fact196 Shared00.fact22 fact67 fact68 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact70 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic47 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact72 : SecondCountableTopology (sp4) :=
  propLogic56 _ _ _ Shared00.fact27 Shared02.fact187 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) :=
  propLogic5 _ _ Shared02.fact184 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact74 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic33 _ _ _ fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h157 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h150 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact72 fact74 h157
  exact h150
private theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic33 _ _ _ Shared02.fact190 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact77 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic33 _ _ _ Shared02.fact189 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact78 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic33 _ _ _ Shared02.fact184 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact79 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic56 _ _ _ Shared00.fact57 Shared02.fact197 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic56 _ _ _ Shared00.fact6 Shared02.fact183 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact81 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic56 _ _ _ Shared00.fact19 Shared02.fact196 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty ℕ := by
  have h173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h173
  have h172 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h173
    exact (inferInstance))
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h174 : Nonempty ℕ := condition82
  let : Nonempty ℕ := h174
  have h171 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h171
private theorem fact84 : ¬(PreconnectedSpace (sp2)) :=
  have _h175 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition83
  have _h176 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact85 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h179 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition83
  have _h180 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_locallyConnected
private theorem fact87 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact86 («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic101 _ _ _ Shared02.fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact90 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact89 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact45 («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact92 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact47 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ fact49 («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic101 _ _ _ fact51 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum) :=
  propLogic23 _ _ _ Shared02.fact181 fact51 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic101 _ _ _ fact95 («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact97 : ¬(DiscreteTopology TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact86 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact98 : ¬(DiscreteTopology (sp2)) :=
  propLogic101 _ _ _ fact97 («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact99 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic101 _ _ _ fact55 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact100 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact102 : ¬(CompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared02.fact373 («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact103 : LocallyCompactSpace (sp2) :=
  propLogic98 _ _ _ Shared02.fact397 fact67 («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact104 : SigmaCompactSpace (sp2) :=
  propLogic98 _ _ _ Shared02.fact414 Shared02.fact191 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ fact62 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact106 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic102 _ _ _ Shared02.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h223 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := condition83
  have _h224 : Nonempty TopologyByExample.PolCompactum := condition38
  propLogic182 _ _ _ _ _ Shared02.fact415 fact47 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact410 Shared02.fact187 Shared02.fact405 Shared02.fact389 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_rigid
private theorem fact112 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic119 _ _ _ fact111 («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact113 : SecondCountableTopology (sp2) :=
  propLogic98 _ _ _ Shared02.fact410 Shared02.fact187 («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic101 _ _ _ fact73 («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h239 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h234 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact113 fact114 h239
  exact h234
private theorem fact116 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic101 _ _ _ Shared02.fact190 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact117 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic101 _ _ _ Shared02.fact189 («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact118 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic101 _ _ _ Shared02.fact184 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact119 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared02.fact419 Shared02.fact197 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic98 _ _ _ Shared02.fact383 Shared02.fact183 («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact121 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ Shared02.fact412 Shared02.fact196 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact122 : ¬(Subsingleton TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact123 : ¬(PreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic206 _ _ _ _ Shared02.fact193 Shared02.fact195 fact122 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolCompactum)))
private theorem fact124 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact125 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum) :=
  propLogic54 _ _ _ Shared02.fact192 fact45 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact126 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PolCompactum)))
private theorem fact127 : ¬(ContractibleSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact128 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum) :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic13 _ _ _ Shared02.fact195 fact97 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PolCompactum)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := by
  have h273 : (SecondCountableTopology TopologyByExample.PolCompactum) → (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) := by
    clear * -
    let X : Type _ := TopologyByExample.PolCompactum
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.PolCompactum := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
  have h272 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) (SecondCountableTopology TopologyByExample.PolCompactum) Shared02.fact187 fact73 h273
  exact h272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.MetricFan := by
  have h276 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h276
private theorem fact134 : ¬(PreconnectedSpace (sp5)) :=
  have _h275 : Nonempty (ℝ × ℝ) := condition1
  have _h277 : Nonempty TopologyByExample.MetricFan := condition133
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact135 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h280 : Nonempty (ℝ × ℝ) := condition1
  have _h281 : Nonempty TopologyByExample.MetricFan := condition133
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact136 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact167 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact137 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact138 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact139 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact141 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact142 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact227 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact231 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact144 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact213 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact145 : ¬(DiscreteTopology (sp5)) :=
  propLogic33 _ _ _ Shared02.fact163 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact146 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact208 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact147 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact148 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact149 : ¬(CompactSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact153 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact150 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact149 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact151 : SigmaCompactSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact221 Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact168 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact153 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic57 _ _ _ Shared02.fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h320 : Nonempty (ℝ × ℝ) := condition1
  have _h321 : Nonempty TopologyByExample.MetricFan := condition133
  propLogic207 _ _ _ Shared01.fact204 Shared02.fact167 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic173 _ _ _ _ _ _ _ Shared01.fact219 Shared02.fact171 Shared02.fact154 Shared02.fact163 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact157 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic51 _ _ _ Shared02.fact170 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact159 : SecondCountableTopology (sp5) :=
  propLogic56 _ _ _ Shared01.fact219 Shared02.fact171 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact160 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic40 _ _ _ Shared01.fact191 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h336 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h331 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact159 fact160 h336
  exact h331
private theorem fact162 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact163 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact192 Shared02.fact164 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact164 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact183 Shared02.fact160 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact165 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact228 Shared02.fact179 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact166 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact175 Shared02.fact156 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact167 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact220 Shared02.fact172 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty (ℕ → Bool) := by
  have h351 : Nonempty (ℕ → Bool) := inferInstance
  exact h351
private theorem fact169 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h350 : Nonempty (ℝ × ℝ) := condition1
  have _h352 : Nonempty (ℕ → Bool) := condition168
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact170 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h355 : Nonempty (ℝ × ℝ) := condition1
  have _h356 : Nonempty (ℕ → Bool) := condition168
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact171 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact172 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact173 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact174 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact173 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact175 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact176 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact177 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact227 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact178 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact231 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact179 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact180 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact208 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact182 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact183 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact184 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact173 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact185 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact201 Shared02.fact43 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact186 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact221 Shared02.fact47 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact187 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic33 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact188 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic45 _ _ _ Shared01.fact198 Shared02.fact30 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact189 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h395 : Nonempty (ℝ × ℝ) := condition1
  have _h396 : Nonempty (ℕ → Bool) := condition168
  propLogic207 _ _ _ Shared01.fact204 Shared02.fact44 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact190 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact189 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact191 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic34 _ _ _ Shared01.fact180 Shared02.fact32 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact192 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact193 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact194 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact219 Shared02.fact20 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact195 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact191 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := by
  have h411 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
  have h406 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) fact194 fact195 h411
  exact h406
private theorem fact197 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact198 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact192 Shared02.fact36 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact199 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact183 Shared02.fact34 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact200 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact228 Shared02.fact67 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact201 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact175 Shared02.fact3 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact202 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic56 _ _ _ Shared01.fact220 Shared02.fact58 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := by
  have h426 : Nonempty (ℝ × ℝ) := condition1
  let : Nonempty (ℝ × ℝ) := h426
  have h425 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty Bool := by
  have h429 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h429
  have h428 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h429
    exact (inferInstance))
  exact h428
private theorem fact205 : ¬(PreconnectedSpace (sp6)) :=
  have _h427 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition203
  have _h430 : Nonempty Bool := condition204
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h433 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition203
  have _h434 : Nonempty Bool := condition204
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact207 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic99 _ _ _ fact171 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact209 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic99 _ _ _ fact173 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact211 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic99 _ _ _ fact175 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact212 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic99 _ _ _ fact176 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact213 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic99 _ _ _ fact177 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic99 _ _ _ fact178 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic99 _ _ _ fact179 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact216 : ¬(DiscreteTopology (sp6)) :=
  propLogic99 _ _ _ fact180 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact217 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic99 _ _ _ fact181 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact218 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact219 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact205 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact220 : ¬(CompactSpace (sp6)) :=
  propLogic99 _ _ _ fact184 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact221 : LocallyCompactSpace (sp6) :=
  propLogic98 _ _ _ fact185 Shared03.fact95 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact222 : SigmaCompactSpace (sp6) :=
  propLogic98 _ _ _ fact186 Shared03.fact104 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic101 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact224 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic102 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h473 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition203
  have _h474 : Nonempty Bool := condition204
  propLogic125 _ _ _ fact171 Shared03.fact96 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact226 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact227 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic10 _ _ _ fact191 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact228 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact229 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic119 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact230 : SecondCountableTopology (sp6) :=
  propLogic98 _ _ _ fact194 Shared03.fact102 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic99 _ _ _ fact195 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h489 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h484 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact230 fact231 h489
  exact h484
private theorem fact233 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic99 _ _ _ fact197 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact234 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic98 _ _ _ fact198 Shared03.fact87 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact235 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic98 _ _ _ fact199 Shared03.fact85 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact236 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic98 _ _ _ fact200 Shared03.fact110 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact237 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic98 _ _ _ fact201 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact238 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic98 _ _ _ fact202 Shared03.fact103 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact239 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h503 : Nonempty (ℝ × ℝ) := condition1
  have _h504 : Nonempty Bool := condition204
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h507 : Nonempty (ℝ × ℝ) := condition1
  have _h508 : Nonempty Bool := condition204
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact241 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact204 Shared03.fact96 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact242 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact243 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact245 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact246 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact223 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact247 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact227 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact248 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact231 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact213 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact250 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact190 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact251 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact208 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact252 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact253 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic5 _ _ fact239 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact254 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact173 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact255 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact201 Shared03.fact95 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact256 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact221 Shared03.fact104 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic33 _ _ _ Shared03.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact258 : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic57 _ _ _ Shared03.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h547 : Nonempty (ℝ × ℝ) := condition1
  have _h548 : Nonempty Bool := condition204
  propLogic144 _ _ _ _ _ Shared01.fact223 Shared03.fact98 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact260 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact261 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic34 _ _ _ Shared01.fact180 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6 _ _ fact260 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact263 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic51 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact264 : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact219 Shared03.fact102 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact265 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact191 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h563 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) := by
    clear * -
    let X : Type _ := (ℝ × ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
  have h558 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) fact264 fact265 h563
  exact h558
private theorem fact267 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact268 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact192 Shared03.fact87 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact269 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact183 Shared03.fact85 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact270 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact228 Shared03.fact110 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact175 Shared03.fact71 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact272 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic56 _ _ _ Shared01.fact220 Shared03.fact103 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact273 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h577 : Nonempty Bool := condition204
  have _h578 : Nonempty (ℝ × ℝ) := condition1
  propLogic99 _ _ _ Shared03.fact79 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h581 : Nonempty Bool := condition204
  have _h582 : Nonempty (ℝ × ℝ) := condition1
  propLogic99 _ _ _ Shared03.fact80 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact275 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact96 Shared01.fact204 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact276 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic5 _ _ Shared01.fact190 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact277 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic116 _ _ _ Shared03.fact78 fact276 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact278 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact279 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h593 : Nonempty Bool := condition204
  have _h594 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact225 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact280 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h597 : Nonempty Bool := condition204
  have _h598 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact223 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact281 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h601 : Nonempty Bool := condition204
  have _h602 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact227 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact282 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have _h605 : Nonempty Bool := condition204
  have _h606 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact231 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have _h609 : Nonempty Bool := condition204
  have _h610 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact213 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact284 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have _h613 : Nonempty Bool := condition204
  propLogic39 _ _ Shared01.fact190 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact285 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have _h616 : Nonempty Bool := condition204
  have _h617 : Nonempty (ℝ × ℝ) := condition1
  propLogic119 _ _ _ Shared01.fact208 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact286 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact104 Shared01.fact221 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact287 : RegularSpace (ℝ × ℝ) :=
  propLogic58 _ _ Shared03.fact242 Shared03.fact242 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact288 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact100 fact287 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact289 : T1Space (ℝ × ℝ) :=
  propLogic58 _ _ Shared03.fact221 Shared03.fact221 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact290 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact107 fact289 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact291 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have _h631 : Nonempty Bool := condition204
  have _h632 : Nonempty (ℝ × ℝ) := condition1
  propLogic119 _ _ _ Shared01.fact184 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact292 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic95 _ _ _ _ _ fact286 fact288 fact290 fact291 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact293 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic99 _ _ _ Shared03.fact81 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact294 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic117 _ _ _ Shared03.fact88 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact295 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have _h640 : Nonempty Bool := condition204
  have _h641 : Nonempty (ℝ × ℝ) := condition1
  propLogic101 _ _ _ Shared01.fact173 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact296 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact95 Shared01.fact201 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic100 _ _ _ Shared03.fact97 Shared01.fact206 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact298 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic101 _ _ _ Shared01.fact198 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact299 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact93 Shared01.fact199 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact300 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact73 Shared01.fact170 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact301 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic232 _ _ _ _ _ Shared03.fact70 Shared01.fact180 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact302 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact67 Shared01.fact169 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact303 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have _h658 : Nonempty Bool := condition204
  have _h659 : Nonempty (ℝ × ℝ) := condition1
  propLogic117 _ _ _ Shared03.fact101 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact304 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact102 Shared01.fact219 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact305 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have _h665 : Nonempty Bool := condition204
  have _h666 : Nonempty (ℝ × ℝ) := condition1
  propLogic119 _ _ _ Shared01.fact191 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h668 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h661 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact304 fact305 h668
  exact h661
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic233 _ _ _ _ _ _ _ _ Shared03.fact70 Shared01.fact192 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact308 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact85 Shared01.fact183 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact309 : CompletelyNormalSpace ((Bool) × (ℝ × ℝ)) :=
  have _h675 : Nonempty Bool := condition204
  propLogic35 _ _ _ Shared03.fact70 Shared01.fact179 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact310 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic20 _ _ _ _ fact304 fact309 fact308 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact71 Shared01.fact175 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact312 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic10 _ _ _ Shared03.fact103 Shared01.fact220 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition313 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h684 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h684
private theorem fact314 : ¬(PreconnectedSpace (sp3)) :=
  have _h683 : Nonempty (ℕ → ℕ) := condition37
  have _h685 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition313
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact315 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h688 : Nonempty (ℕ → ℕ) := condition37
  have _h689 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition313
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact316 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact48 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact318 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic33 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact318 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact320 : TopologyByExample.TotallyPathDisconnectedSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact56 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact321 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic33 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact322 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic33 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic33 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact324 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact52 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact325 : ¬(DiscreteTopology (sp3)) :=
  propLogic40 _ _ _ Shared00.fact30 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact326 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic33 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact327 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact328 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact314 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact329 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact330 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact47 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact53 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact332 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic33 _ _ _ Shared01.fact380 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic45 _ _ _ Shared00.fact45 Shared01.fact376 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h729 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h729
private theorem fact335 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h728 : Nonempty (ℕ → ℕ) := condition37
  have _h730 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition334
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact43 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact336 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact337 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h735 : Nonempty (ℕ → ℕ) := condition37
  have _h736 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition334
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact19 Shared01.fact364 Shared00.fact43 Shared01.fact362 Shared01.fact367 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact336 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact339 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic47 _ _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact340 : SecondCountableTopology (sp3) :=
  propLogic56 _ _ _ Shared00.fact27 Shared01.fact363 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact341 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic33 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h747 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h742 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact340 fact341 h747
  exact h742
private theorem fact343 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact29 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact344 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact35 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact345 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact25 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact346 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact57 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact6 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact348 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic56 _ _ _ Shared00.fact19 Shared01.fact364 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact349 : ¬(PreconnectedSpace (sp1)) :=
  have _h761 : Nonempty (ℕ → Bool) := condition168
  have _h762 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition313
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact350 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h765 : Nonempty (ℕ → Bool) := condition168
  have _h766 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition313
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic40 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact352 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact349 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact353 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic33 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact354 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact355 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic33 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact356 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic33 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic33 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic40 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(DiscreteTopology (sp1)) :=
  propLogic40 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact361 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact362 : CompactSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact8 Shared01.fact352 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : SigmaCompactSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact47 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h795 : Nonempty (ℕ → Bool) := condition168
  have _h796 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition334
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact61 Shared01.fact362 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact365 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact364 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact366 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h801 : Nonempty (ℕ → Bool) := condition168
  have _h802 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition334
  propLogic218 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact58 Shared01.fact364 Shared02.fact61 Shared01.fact362 Shared01.fact367 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact367 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic47 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic219 _ _ _ _ _ Shared02.fact8 Shared01.fact352 Shared01.fact377 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact370 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic33 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact371 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact35 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact36 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact373 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact34 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact374 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic56 _ _ _ Shared02.fact67 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact375 : T1Space (sp0) :=
  propLogic98 _ _ _ Shared02.fact398 Shared01.fact386 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic158 _ _ _ Shared01.fact147 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(DiscreteTopology (sp0)) :=
  propLogic99 _ _ _ Shared02.fact388 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact377 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact379 : ¬(PreconnectedSpace (sp0)) :=
  propLogic206 _ _ _ _ fact375 fact376 fact378 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp0)))
private theorem fact380 : TopologyByExample.TotallyPathDisconnectedSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact416 Shared01.fact385 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  propLogic192 _ _ _ fact380 fact378 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp0)))
private theorem fact382 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact400 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : CompactSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact374 Shared01.fact352 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact384 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ Shared01.fact352 Shared01.fact378 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : NormalSpace (sp0) :=
  propLogic98 _ _ _ Shared01.fact154 fact384 («conditional_rule.sum-normal» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ Shared02.fact109 Shared02.fact113 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact387 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ _ fact386 Shared01.fact162 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact388 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact387 Shared01.fact160 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact389 : ¬(TopologyByExample.StronglyConnectedSpace (sp0)) :=
  propLogic117 _ _ _ fact388 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic191 _ _ _ _ fact383 fact385 fact389 (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (sp0)))
private theorem fact391 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic101 _ _ _ Shared01.fact374 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact392 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact391 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact393 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact381 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact394 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact388 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact396 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact387 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact397 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic101 _ _ _ Shared01.fact382 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact398 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact399 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact400 : LocallyCompactSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact396 Shared01.fact365 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact401 : SigmaCompactSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact413 Shared01.fact379 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact402 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared01.fact146 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact403 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact147 Shared01.fact371 («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact404 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact405 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic183 _ _ _ _ _ _ _ Shared02.fact409 Shared01.fact363 Shared02.fact377 Shared02.fact388 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact406 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact404 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact407 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic117 _ _ _ Shared01.fact156 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact408 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic127 _ _ _ _ _ Shared02.fact374 Shared01.fact352 Shared01.fact377 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact409 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic101 _ _ _ Shared01.fact372 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact410 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact386 Shared01.fact368 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact411 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact390 Shared01.fact369 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact412 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact384 Shared01.fact370 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact413 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact418 Shared01.fact389 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact414 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact382 Shared01.fact359 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact415 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic98 _ _ _ Shared02.fact411 Shared01.fact364 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨fact3, fact4, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact30, fact29, fact31, fact32, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact35, fact36⟩, realises36⟩
-- 0000000000000000000100000000001: sum(baire-space, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact39, fact40, fact41, fact42, fact44, fact46, fact48, fact50, fact52, fact53, fact54, fact56, fact43, fact57, fact58, fact59, fact60, fact61, fact63, fact64, fact65, fact66, fact69, fact70, fact71, fact75, fact74, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  Core.mk_realises 1074266112 (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact43) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact75) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074266112 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact80, fact81⟩, realises53⟩
-- 0000000000000000110100000000001: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact84, fact85, fact87, fact88, fact90, fact91, fact92, fact93, fact94, fact96, fact98, fact99, fact89, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact112, fact115, fact114, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  Core.mk_realises 1074462720 (dec_false fact84) (dec_false fact85) (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact89) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact115) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact120, fact121⟩, realises55⟩
-- 0000000000000001110100000000001: pol-compactum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(PreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(LocallyConnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallySeparatedSpace TopologyByExample.PolCompactum)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum)) ∧ (¬(DiscreteTopology TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum)) ∧ (¬(ContractibleSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum)) ∧ (CompactSpace TopologyByExample.PolCompactum) ∧ (LocallyCompactSpace TopologyByExample.PolCompactum) ∧ (SigmaCompactSpace TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum)) ∧ (¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum) := ⟨fact123, fact124, fact86, fact125, fact126, fact45, fact47, fact49, fact51, fact95, fact97, fact55, Shared02.fact194, fact127, fact128, Shared02.fact180, fact67, Shared02.fact191, fact62, Shared02.fact195, fact129, fact130, fact68, fact131, fact111, fact132, fact73, Shared02.fact190, Shared02.fact189, Shared02.fact184, Shared02.fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.PolCompactum) = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  Core.mk_realises 1074495488 (dec_false fact123) (dec_false fact124) (dec_false fact86) (dec_false fact125) (dec_false fact126) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact95) (dec_false fact97) (dec_false fact55) (dec_false Shared02.fact194) (dec_false fact127) (dec_false fact128) (dec_true Shared02.fact180) (dec_true fact67) (dec_true Shared02.fact191) (dec_false fact62) (dec_true Shared02.fact195) (dec_false fact129) (dec_false fact130) (dec_false fact68) (dec_false fact131) (dec_false fact111) (dec_false fact132) (dec_false fact73) (dec_false Shared02.fact190) (dec_false Shared02.fact189) (dec_false Shared02.fact184) (dec_true Shared02.fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolCompactum), inferInstance, ⟨Shared02.fact183, Shared02.fact196⟩, realises56⟩
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact134, fact135, fact136, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact138, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact161, fact160, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact138) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact161) (dec_false fact160) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact166, fact167⟩, realises80⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact169, fact170, fact171, fact172, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact173, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact196, fact195, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact173) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact196) (dec_false fact195) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact201, fact202⟩, realises87⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact205, fact206, fact207, fact208, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact209, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact232, fact231, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact209) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact232) (dec_false fact231) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact237, fact238⟩, realises90⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨fact239, fact240, fact241, fact242, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact243, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact266, fact265, fact267, fact268, fact269, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact243) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact266) (dec_false fact265) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨fact271, fact272⟩, realises91⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact273, fact274, fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact292, fact293, fact294, fact295, fact296, fact286, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact306, fact305, fact291, fact307, fact308, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact286) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact306) (dec_false fact305) (dec_false fact291) (dec_true fact307) (dec_true fact308) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact311, fact312⟩, realises96⟩
-- 0000010000000000000000000001111: sum(baire-space, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact314, fact315, fact316, fact317, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact318, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact335, fact336, fact337, fact338, fact339, fact342, fact341, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  Core.mk_realises 2013265952 (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact318) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact342) (dec_false fact341) (dec_true fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact347, fact348⟩, realises103⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact349, fact350, fact351, fact352, fact354, Shared01.fact470, fact355, fact356, fact357, fact358, fact359, Shared01.fact468, fact353, fact360, fact361, fact362, Shared01.fact466, fact363, Shared01.fact467, Shared01.fact465, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact354) (dec_true Shared01.fact470) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false Shared01.fact468) (dec_false fact353) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_true Shared01.fact466) (dec_true fact363) (dec_false Shared01.fact467) (dec_false Shared01.fact465) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared01.fact464, Shared01.fact469⟩, realises116⟩
-- 0000010000000001110100000001111: sum(one-point-compactification(discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact379, fact381, fact382, fact390, fact392, fact380, fact393, fact394, fact395, fact396, fact377, fact397, fact391, fact398, fact399, fact383, fact400, fact401, fact402, fact376, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  Core.mk_realises 2014019616 (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact390) (dec_false fact392) (dec_true fact380) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact377) (dec_false fact397) (dec_false fact391) (dec_false fact398) (dec_false fact399) (dec_true fact383) (dec_true fact400) (dec_true fact401) (dec_false fact402) (dec_true fact376) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019616 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact414, fact415⟩, realises139⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
