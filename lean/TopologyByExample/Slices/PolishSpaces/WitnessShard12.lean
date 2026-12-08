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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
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
private noncomputable abbrev sp0 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp1 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private theorem fact0 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h2 : Nonempty (ℕ → ℝ) := inferInstance
  have _h3 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h6 : Nonempty (ℕ → ℝ) := inferInstance
  have _h7 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ _ Shared01.fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact114 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact113 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact11 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact115 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact13 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact117 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact15 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact19 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact27 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact26 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact28 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact30 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact31 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact32 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic56 _ _ _ _ Shared01.fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact33 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact31 fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic57 _ _ fact31 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic57 _ _ fact32 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic54 _ _ _ fact34 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact37 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic91 _ _ _ Shared00.fact102 Shared00.fact87 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h78 : Nonempty (ℕ → ℝ) := inferInstance
  have _h79 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic153 _ _ _ fact37 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact40 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact42 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact13 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact43 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact33 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact44 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h91 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic72 _ _ _ _ _ fact41 fact42 fact43 fact32 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact45 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic62 _ _ _ _ _ _ fact41 fact42 fact43 fact32 fact18 (fun _ _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact48 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic49 _ _ _ fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact49 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact110 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact50 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact51 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact49 fact50 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h109 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h100 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact51 fact53 h109
  exact h100
private theorem fact55 : RegularSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact106 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact56 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact103 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact57 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact58 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact59 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact60 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic29 _ _ _ _ fact49 fact58 fact59 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact61 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic30 _ _ _ _ fact49 fact55 fact60 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact62 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact61 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact62 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact64 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact61 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact60 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact66 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact59 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact67 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact83 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact67 fact41 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact69 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact109 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact70 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact69 fact42 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact71 : ¬(PreconnectedSpace (sp1)) :=
  have h142 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h142
  have _h141 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h143 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h147 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h147
  have _h146 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h148 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact73 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact74 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact73 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact75 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact74 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact76 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact71 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact77 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact78 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact16 fact77 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact79 : T1Space (sp1) :=
  propLogic64 _ _ _ fact78 Shared00.fact112 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact114 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact81 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic23 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact82 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact113 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact83 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact115 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact117 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact108 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact86 : ¬(DiscreteTopology (sp1)) :=
  propLogic43 _ _ _ Shared00.fact92 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact105 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact88 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact89 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact90 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact17 fact89 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact91 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ Shared00.fact88 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
private theorem fact92 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic64 _ _ _ fact90 fact91 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact93 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact72 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact95 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact82 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact96 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact97 : RegularSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact14 fact96 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact98 : RegularSpace (sp1) :=
  propLogic64 _ _ _ fact97 Shared00.fact106 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact99 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact100 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact5 fact99 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact101 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic64 _ _ _ fact100 Shared00.fact116 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact102 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact98 fact101 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact103 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact104 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact13 fact103 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact105 : SigmaCompactSpace (sp1) :=
  propLogic64 _ _ _ fact104 Shared00.fact97 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact106 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared00.fact104 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact107 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact108 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact109 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact110 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic58 _ _ _ Shared00.fact30 fact109 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact111 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic58 _ _ _ fact110 Shared00.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h228 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h228
  have _h227 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h229 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic69 _ _ _ fact74 Shared00.fact102 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact112 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact114 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact115 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact116 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact117 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h242 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact114 fact115 fact116 fact77 fact109 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact118 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared00.fact12 fact117 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact119 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact120 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic1 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact113 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared00.fact107 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact123 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact22 fact116 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact124 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ fact123 Shared00.fact110 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact125 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ fact125 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h259 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h250 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact124 fact126 h259
  exact h250
private theorem fact128 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact129 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact18 fact128 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact130 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ Shared00.fact88 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
private theorem fact131 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic64 _ _ _ fact129 fact130 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact132 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact133 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact19 fact132 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact134 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
private theorem fact135 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact133 fact134 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact136 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact137 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact23 fact136 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact137 Shared00.fact89 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact139 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h286 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h285 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact139 h286
    exact h285
private theorem fact141 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact116 fact140 fact136 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact142 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact44 fact141 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h291 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * - 
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h290 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.fact99 h291
    exact h290
private theorem fact144 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic12 _ _ _ _ Shared00.fact110 fact143 Shared00.fact89 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
private theorem fact145 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact142 fact144 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact146 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact147 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact6 fact146 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ fact147 Shared00.fact83 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact149 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact150 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact40 fact149 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact151 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ fact150 Shared00.fact109 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact152 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h307 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h308 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact153 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h311 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h312 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact154 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact102 Shared00.fact102 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact155 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ fact152 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact156 : T1Space (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact112 Shared00.fact112 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact157 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact114 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact158 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogic23 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem fact159 : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact113 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact160 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact115 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact161 : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact117 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact108 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact163 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact92 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact164 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact105 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem fact165 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogic166 _ _ fact91 fact91 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem fact166 : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ fact153 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact167 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem fact168 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact82 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact169 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact106 Shared00.fact106 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
private theorem fact170 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact116 Shared00.fact116 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact171 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic1 _ _ _ fact169 fact170 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℝ ⊕ ℝ)))
private theorem fact172 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact97 Shared00.fact97 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic152 _ _ Shared00.fact104 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact174 : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogic162 _ _ Shared00.fact94 Shared00.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact175 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact176 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact177 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact178 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact179 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic157 _ _ Shared00.fact107 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact180 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := TopologyByExample.PolishSpaces.puncturedOpenInterval_linearlyOrderable
private theorem fact181 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact88 Shared00.fact88 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem fact182 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ fact130 fact130 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem fact183 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ fact134 fact134 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact184 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact89 Shared00.fact89 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact185 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ fact144 fact144 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact83 Shared00.fact83 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact187 : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogic166 _ _ Shared00.fact109 Shared00.fact109 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact188 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h377 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h378 : Nonempty Unit := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact189 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h381 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h382 : Nonempty Unit := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact190 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact102 Shared00.fact65 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact191 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic24 _ _ fact188 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact192 : T1Space (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact112 Shared00.fact75 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact193 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact114 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic23 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact195 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact113 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact196 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact115 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact197 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact117 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact108 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact199 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact92 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact105 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact201 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ fact91 Shared00.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact202 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic24 _ _ fact189 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact204 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic168 _ _ _ Shared00.fact82 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact205 : RegularSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact106 Shared00.fact70 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (Unit)))
private theorem fact206 : WeaklyLocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact116 Shared00.fact78 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact207 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic1 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℝ ⊕ Unit)))
private theorem fact208 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact97 Shared00.fact73 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic169 _ _ _ Shared00.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact210 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic170 _ _ _ Shared00.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h427 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h428 : Nonempty Unit := inferInstance
  propLogic105 _ _ _ _ _ Shared00.fact113 Shared00.fact76 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic24 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact213 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic20 _ _ _ fact119 Shared00.fact57 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic24 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic171 _ _ _ Shared00.fact107 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact216 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) := TopologyByExample.PolishSpaces.realLinePlusPoint_not_linearlyOrderable
private theorem fact217 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact88 Shared00.fact49 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact218 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ fact130 Shared00.fact59 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact219 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ fact134 Shared00.fact61 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact89 Shared00.fact58 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact221 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ fact144 Shared00.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact222 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact83 Shared00.fact53 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact223 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic167 _ _ _ Shared00.fact109 Shared00.fact72 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
private theorem fact224 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact91 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact225 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact224 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact226 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem fact227 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact225 fact226 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact228 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
private theorem fact230 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact231 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic119 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact232 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h464 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h464
  have h465 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h465
  have _h463 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h466 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic43 _ _ _ fact231 («conditional_rule.product-path-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact233 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
private theorem fact234 : ¬(LocallyConnectedSpace (sp0)) :=
  have h470 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h470
  have h471 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h471
  have _h469 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h472 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic43 _ _ _ fact233 («conditional_rule.product-locally-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact235 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact236 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h479 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic85 _ _ fact235 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact237 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact236 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact238 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic84 _ _ _ fact237 fact230 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact239 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact238 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact118 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h489 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h490 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact240 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h493 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h493
  have h494 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h494
  have _h492 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h495 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact241 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact243 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact117 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact244 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h501 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h502 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact243 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact245 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h505 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h505
  have h506 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h506
  have _h504 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h507 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact244 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact246 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact119 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact247 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h513 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h514 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact246 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact248 : ¬(TotallySeparatedSpace (sp0)) :=
  have h517 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h517
  have h518 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h518
  have _h516 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h519 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact247 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact249 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic50 _ _ Shared03.fact121 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact250 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h525 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h526 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact249 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact251 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h529 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h529
  have h530 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h530
  have _h528 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h531 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact250 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic45 _ _ Shared03.fact103 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h537 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h538 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic55 _ _ _ fact252 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h541 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h541
  have h542 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h542
  have _h540 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h543 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact253 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact255 : ¬(DiscreteTopology (sp0)) :=
  have _h546 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic85 _ _ fact236 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact256 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact240 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact257 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h552 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h553 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact256 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact258 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h556 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h556
  have h557 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h557
  have _h555 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h558 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact257 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact259 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact87 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact259 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact261 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact262 : T1Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact102 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact263 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact262 Shared02.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact264 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact265 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic31 _ _ _ _ fact224 fact262 fact264 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (ℕ → unitInterval)))
private theorem fact266 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic55 _ _ _ fact265 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact267 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic24 _ _ fact233 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact268 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact226 fact267 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact269 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h582 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h582
  have h583 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h583
  have _h581 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h584 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ fact261 fact263 fact266 fact268 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact270 : ¬(ContractibleSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic24 _ _ fact231 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact271 : ¬(ContractibleSpace (sp0)) :=
  propLogic43 _ _ _ fact270 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact272 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic49 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact273 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic86 _ _ _ fact272 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact274 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h596 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h597 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact78 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact275 : ¬(CompactSpace (sp0)) :=
  have h600 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h600
  have h601 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h601
  have _h599 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h602 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact274 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact276 : ¬(WeaklyLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h607 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h608 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic48 _ _ _ Shared02.fact77 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact277 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h611 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h611
  have h612 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h612
  have _h610 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h613 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic47 _ _ _ fact276 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact278 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact277 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact279 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic52 _ _ Shared03.fact84 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact280 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact279 Shared02.fact92 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact281 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem fact282 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact283 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact284 : T2Space (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact101 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact285 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact286 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact287 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ _ _ _ fact284 fact285 fact279 fact286 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic54 _ _ _ fact287 Shared02.fact98 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact289 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem fact290 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact291 : CountablyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact292 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact293 : BaireSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact294 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic32 _ _ _ _ _ fact290 fact293 fact282 fact294 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic58 _ _ _ fact288 fact295 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact297 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic47 _ _ _ fact266 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact298 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact284 Shared02.fact88 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact299 : T2Space (sp0) :=
  propLogic1 _ _ _ fact298 fact290 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact300 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ _ fact299 fact278 fact296 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact301 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact300 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact302 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact113 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact303 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact302 Shared02.fact100 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact304 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem fact305 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact303 fact304 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact306 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact307 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact289 fact306 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact308 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact260 fact307 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact309 : BaireSpace (sp0) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact283 fact305 fact299 fact309 fact278 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact311 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact301 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact312 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact313 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h674 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h675 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact312 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact314 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h678 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h678
  have h679 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h679
  have _h677 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h680 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact313 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := by
  have h684 : (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) → (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.PseudoArcConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space)
  have h683 : ¬(∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) (∃ o : LinearOrder TopologyByExample.PseudoArcConstruction.Space, @OrderTopology TopologyByExample.PseudoArcConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) fact226 fact233 h684
  exact h683
private theorem fact316 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h686 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h686
  have h687 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h687
  have _h685 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h688 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic150 _ _ _ _ _ fact281 fact315 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact317 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h692 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h693 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic101 _ _ _ fact240 Shared02.fact101 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact318 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h696 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h696
  have h697 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h697
  have _h695 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h698 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact317 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact319 : RegularSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact110 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact320 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact85 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact321 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact322 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact323 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact324 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic29 _ _ _ _ fact302 fact322 fact323 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact325 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ _ _ fact302 fact319 fact324 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact326 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ fact325 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact327 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h716 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h717 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact326 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact328 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h720 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h720
  have h721 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h721
  have _h719 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h722 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact327 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact329 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h726 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h727 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact325 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact330 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h730 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h730
  have h731 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h731
  have _h729 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h732 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact329 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact331 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h736 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h737 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact324 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact332 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h740 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h740
  have h741 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h741
  have _h739 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h742 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact331 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact333 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h746 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h747 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic82 _ _ _ fact323 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact334 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h750 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h750
  have h751 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h751
  have _h749 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have _h752 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic86 _ _ _ fact333 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact335 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic44 _ _ Shared03.fact114 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact336 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic14 _ _ _ fact335 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact337 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact338 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact336 fact337 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact339 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact87 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact340 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact86 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact341 : T1Space (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact112 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact342 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic23 _ _ _ fact341 fact8 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact343 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact344 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact345 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact346 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact347 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic172 _ _ _ _ Shared00.fact90 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact348 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact82 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact349 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact350 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact349 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact351 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact352 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ Shared00.fact93 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact353 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact354 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
private theorem fact355 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic7 _ _ fact345 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℝ)))
private theorem fact356 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ _ fact352 fact355 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h795 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * - 
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h794 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) fact49 fact52 h795
  exact h794
private theorem fact358 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic119 _ _ _ Shared00.fact111 Shared00.fact105 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact359 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact358 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact360 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact33, fact36, fact38, fact39, fact45, fact46, fact48, fact54, fact53, fact63, fact64, fact65, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_true fact33) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_true fact45) (dec_false fact46) (dec_false fact48) (dec_false fact54) (dec_false fact53) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact68, fact70⟩, realises11⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact71, fact72, fact75, fact76, fact81, fact80, fact82, fact83, fact84, fact85, fact86, fact87, fact92, fact93, fact94, fact95, fact102, fact105, fact106, fact111, fact112, fact113, fact120, fact121, fact122, fact127, fact126, fact131, fact135, fact138, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact76) (dec_false fact81) (dec_false fact80) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact102) (dec_true fact105) (dec_false fact106) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact127) (dec_false fact126) (dec_true fact131) (dec_true fact135) (dec_true fact138) (dec_true fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact148, fact151⟩, realises41⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨fact152, fact153, fact154, fact155, fact158, fact157, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact171, fact172, fact173, fact174, fact177, fact176, fact178, fact175, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact158) (dec_false fact157) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_true fact177) (dec_true fact176) (dec_true fact178) (dec_true fact175) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨fact186, fact187⟩, realises83⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact188, fact189, fact190, fact191, fact194, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact194) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_true fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact222, fact223⟩, realises88⟩
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact227, fact232, fact234, fact238, fact239, fact242, fact245, fact248, fact251, fact254, fact255, fact258, fact269, fact271, fact273, fact275, fact278, fact283, fact296, fact297, fact300, fact301, fact310, fact311, fact314, fact316, fact318, fact328, fact330, fact332, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true fact227) (dec_false fact232) (dec_false fact234) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact245) (dec_false fact248) (dec_false fact251) (dec_false fact254) (dec_false fact255) (dec_false fact258) (dec_false fact269) (dec_false fact271) (dec_false fact273) (dec_false fact275) (dec_false fact278) (dec_true fact283) (dec_false fact296) (dec_false fact297) (dec_false fact300) (dec_false fact301) (dec_false fact310) (dec_false fact311) (dec_false fact314) (dec_false fact316) (dec_false fact318) (dec_false fact328) (dec_false fact330) (dec_false fact332) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact308, fact338⟩, realises98⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨fact339, fact340, fact37, fact342, fact343, fact8, fact10, fact12, fact14, fact344, fact345, fact20, fact5, fact346, fact347, fact348, fact350, fact351, fact31, fact34, fact352, fact354, fact40, fact353, fact356, fact357, fact52, fact62, fact61, fact60, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true fact339) (dec_true fact340) (dec_true fact37) (dec_false fact342) (dec_false fact343) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact344) (dec_false fact345) (dec_false fact20) (dec_false fact5) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_false fact351) (dec_true fact31) (dec_false fact34) (dec_true fact352) (dec_true fact354) (dec_true fact40) (dec_true fact353) (dec_false fact356) (dec_false fact357) (dec_false fact52) (dec_false fact62) (dec_false fact61) (dec_false fact60) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨fact67, fact69⟩, realises106⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared00.fact87, Shared00.fact86, Shared00.fact102, fact358, fact359, Shared00.fact114, Shared00.fact113, Shared00.fact115, Shared00.fact117, Shared00.fact108, Shared00.fact92, Shared00.fact105, fact91, fact360, Shared00.fact90, Shared00.fact82, Shared00.fact100, Shared00.fact97, Shared00.fact104, Shared00.fact94, Shared00.fact93, Shared00.fact81, fact119, Shared00.fact79, Shared00.fact107, Shared00.fact99, Shared00.fact88, fact130, fact134, Shared00.fact89, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared00.fact87) (dec_true Shared00.fact86) (dec_true Shared00.fact102) (dec_false fact358) (dec_false fact359) (dec_false Shared00.fact114) (dec_false Shared00.fact113) (dec_false Shared00.fact115) (dec_false Shared00.fact117) (dec_false Shared00.fact108) (dec_false Shared00.fact92) (dec_false Shared00.fact105) (dec_true fact91) (dec_true fact360) (dec_false Shared00.fact90) (dec_false Shared00.fact82) (dec_true Shared00.fact100) (dec_true Shared00.fact97) (dec_false Shared00.fact104) (dec_false Shared00.fact94) (dec_true Shared00.fact93) (dec_true Shared00.fact81) (dec_true fact119) (dec_true Shared00.fact79) (dec_false Shared00.fact107) (dec_true Shared00.fact99) (dec_true Shared00.fact88) (dec_true fact130) (dec_true fact134) (dec_true Shared00.fact89) (dec_true fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared00.fact83, Shared00.fact109⟩, realises114⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
