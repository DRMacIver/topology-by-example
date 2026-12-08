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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Plane
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp1 := ((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have _h2 : Nonempty (ℝ × ℝ) := inferInstance
  have _h5 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h9
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have _h8 : Nonempty (ℝ × ℝ) := inferInstance
  have _h11 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ _ Shared01.fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h25 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h26 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact114 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h31 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h32 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact113 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact11 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h37 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h38 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact115 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact13 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h43 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h44 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact117 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact15 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact19 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h57 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h58 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic157 _ _ Shared00.fact105 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact27 : ¬(WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact26 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact28 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact30 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic48 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic162 _ _ Shared00.fact104 Shared00.fact104 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic152 _ _ Shared00.fact94 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
private theorem fact34 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic56 _ _ _ _ Shared01.fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic57 _ _ fact34 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic54 _ _ _ fact33 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact37 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact102 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h95 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h95
  have h96 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h96
  have _h94 : Nonempty (ℝ × ℝ) := inferInstance
  have _h97 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic153 _ _ _ fact37 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact40 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact42 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact13 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact43 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact33 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact44 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h109 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic72 _ _ _ _ _ fact41 fact42 fact43 fact34 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact45 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic24 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic62 _ _ _ _ _ _ fact41 fact42 fact43 fact34 fact18 (fun _ _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact48 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic49 _ _ _ fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact49 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact110 Shared00.fact110 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact50 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact51 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact49 fact50 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h127 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h118 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) fact51 fact53 h127
  exact h118
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact57 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
private theorem fact58 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact59 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact58 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact60 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact61 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact57 fact60 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact62 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact89 Shared00.fact89 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
private theorem fact63 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact64 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact62 fact63 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact65 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact103 Shared00.fact103 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact66 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
private theorem fact67 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ _ fact49 fact67 fact62 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
private theorem fact69 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact24 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact70 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact71 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact72 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact50 fact71 fact63 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact73 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact68 fact72 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact74 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact83 Shared00.fact83 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact74 fact41 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact76 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact109 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact77 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic79 _ _ _ fact76 fact42 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact78 : ¬(PreconnectedSpace (sp1)) :=
  have h173 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h173
  have h174 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h174
  have h172 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h172
  have _h171 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h176 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h176
  have _h175 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h176
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h181 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h181
  have h182 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h182
  have h180 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h180
  have _h179 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h184 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h184
  have _h183 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h184
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact80 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact78 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact82 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact83 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact85 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact86 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ fact17 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact89 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ fact19 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ fact21 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact91 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact79 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact93 : ¬(CompactSpace (sp1)) :=
  propLogic47 _ _ _ fact25 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact94 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic47 _ _ _ fact27 («conditional_rule.sum-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact95 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact94 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact96 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic47 _ _ _ fact30 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact98 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h227 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h227
  have h228 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h228
  have h226 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h226
  have _h225 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  have h230 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h230
  have _h229 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h230
    exact (inferInstance))
  propLogic69 _ _ _ fact3 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact101 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic1 _ _ _ fact45 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact104 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ fact51 Shared03.fact72 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h245 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h240 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact104 fact105 h245
  exact h240
private theorem fact107 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic47 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact108 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact61 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact109 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact64 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact110 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact73 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact111 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ fact75 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact112 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ fact77 Shared03.fact73 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact113 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h260 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h260
  have h261 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h261
  have _h259 : Nonempty (ℝ × ℝ) := inferInstance
  have _h262 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact114 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h266 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h266
  have h267 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h267
  have _h265 : Nonempty (ℝ × ℝ) := inferInstance
  have _h268 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact115 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact116 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact115 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact117 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic24 _ _ fact113 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact118 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact119 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact121 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact122 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact123 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact124 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact125 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact124 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact127 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact126 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact128 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact129 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic24 _ _ fact114 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact130 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact131 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h304 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h305 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact82 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact132 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact131 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact133 : RegularSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact106 Shared00.fact106 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact134 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact135 : RegularSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact133 fact134 («conditional_rule.sum-regular» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact136 : WeaklyLocallyCompactSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact116 Shared00.fact116 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact137 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact138 : WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact136 fact137 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact139 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact135 fact138 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact140 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact97 Shared00.fact97 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact141 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact142 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact140 fact141 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact143 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact145 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact146 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact147 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact143 fact145 fact141 fact146 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact148 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ fact147 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact149 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact150 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact149 fact126 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact151 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ fact33 fact150 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have h346 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h346
  have h347 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h347
  have _h345 : Nonempty (ℝ × ℝ) := inferInstance
  have _h348 : Nonempty (ℕ → Bool) := inferInstance
  propLogic153 _ _ _ fact37 fact115 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic24 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact154 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact155 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact156 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact157 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact158 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact154 fact155 fact156 fact157 fact150 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact159 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic14 _ _ _ fact40 fact158 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic24 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact161 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact154 fact155 fact156 fact157 fact150 fact126 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact162 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic49 _ _ _ fact161 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact163 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact49 fact156 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := by
  have h376 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))
  have h371 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) fact163 fact164 h376
  exact h371
private theorem fact166 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact167 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact168 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact169 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact57 fact169 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact62 fact171 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact173 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h392 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h391 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact173 h392
    exact h391
private theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact156 fact174 fact171 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact176 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact68 fact175 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact74 fact144 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact178 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact179 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic79 _ _ _ fact76 fact178 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact180 : ¬(PreconnectedSpace (sp0)) :=
  have h404 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h404
  have h405 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h405
  have h403 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h403
  have _h402 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h407 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h407
  have _h406 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h407
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h412 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h412
  have h413 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h413
  have h411 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h411
  have _h410 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h415 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h415
  have _h414 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h415
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact182 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact116 («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact180 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ fact118 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact120 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact121 («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact188 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact122 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact189 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact123 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact125 («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact191 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ fact127 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact128 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact193 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact181 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact194 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact180 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact195 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ fact132 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact196 : RegularSpace (sp0) :=
  propLogic64 _ _ _ fact135 Shared03.fact70 («conditional_rule.sum-regular» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact197 : WeaklyLocallyCompactSpace (sp0) :=
  propLogic64 _ _ _ fact138 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact198 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact196 fact197 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp0)))
private theorem fact199 : SigmaCompactSpace (sp0) :=
  propLogic64 _ _ _ fact142 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact201 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h460 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h460
  have h461 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h461
  have h459 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h459
  have _h458 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  have h463 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h463
  have _h462 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h463
    exact (inferInstance))
  propLogic69 _ _ _ fact116 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact204 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic1 _ _ _ fact159 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact203 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact206 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact207 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ fact163 Shared03.fact72 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact208 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact164 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h478 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h473 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact207 fact208 h478
  exact h473
private theorem fact210 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ fact166 («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact211 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact170 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact212 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact172 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact176 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact214 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ fact177 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact215 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ fact179 Shared03.fact73 («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact216 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h493 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h493
  have h494 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h494
  have _h492 : Nonempty (ℝ × ℝ) := inferInstance
  have _h495 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h499 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h499
  have h500 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h500
  have _h498 : Nonempty (ℝ × ℝ) := inferInstance
  have _h501 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact218 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic91 _ _ _ Shared00.fact102 Shared00.fact87 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact219 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact37 fact218 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact216 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact221 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact222 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact224 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact225 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact226 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h523 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h524 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact108 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact227 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact229 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h529 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic118 _ _ Shared00.fact92 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact230 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact229 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact232 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact217 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact216 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact234 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact131 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact235 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact236 : ¬(WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact235 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact237 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact236 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact238 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact239 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact238 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact241 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic57 _ _ fact241 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact243 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact33 fact242 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact244 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact100 Shared00.fact100 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  have h560 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h560
  have h561 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h561
  have _h559 : Nonempty (ℝ × ℝ) := inferInstance
  have _h562 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic73 _ _ _ fact244 fact241 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact247 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
private theorem fact248 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic14 _ _ _ fact40 fact247 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact246 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℝ))))
private theorem fact250 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h572 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h573 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic157 _ _ Shared00.fact107 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact251 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic82 _ _ _ fact250 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact252 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact110 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact253 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact49 fact252 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact254 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h583 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))
  have h576 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ))) fact253 fact254 h583
  exact h576
private theorem fact256 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact257 : RegularSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact106 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact258 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact103 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact259 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact260 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact261 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact262 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic29 _ _ _ _ fact252 fact260 fact261 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact263 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic30 _ _ _ _ fact252 fact257 fact262 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact264 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact263 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact265 : ¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact262 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact266 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact261 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact267 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact83 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact74 fact267 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact269 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact109 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact270 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)) :=
  propLogic79 _ _ _ fact76 fact269 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℝ)))
private theorem fact271 : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h614 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h614
  have _h613 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h614
    exact (inferInstance))
  have h616 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h616
  have h617 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h617
  have _h615 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic47 _ _ _ Shared03.fact50 («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h621 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h621
  have _h620 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h621
    exact (inferInstance))
  have h623 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h623
  have h624 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h624
  have _h622 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic47 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact273 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact66 fact37 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact274 : ¬(Subsingleton (ℝ × ℝ)) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × ℝ)))
private theorem fact275 : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic84 _ _ _ Shared03.fact49 fact274 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact276 : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h636 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h636
  have _h635 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h636
    exact (inferInstance))
  have h638 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h638
  have h639 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h639
  have _h637 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact278 : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have h643 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h643
  have _h642 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h643
    exact (inferInstance))
  have h645 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h645
  have h646 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h646
  have _h644 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact279 : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have h650 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h650
  have _h649 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h650
    exact (inferInstance))
  have h652 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h652
  have h653 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h653
  have _h651 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact280 : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have h657 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h657
  have _h656 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h657
    exact (inferInstance))
  have h659 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h659
  have h660 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h660
  have _h658 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact14 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have h664 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h664
  have _h663 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h664
    exact (inferInstance))
  have h666 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h666
  have h667 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h667
  have _h665 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact227 («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact282 : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have h671 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h671
  have _h670 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h671
    exact (inferInstance))
  propLogic85 _ _ fact229 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact283 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have h675 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h675
  have _h674 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h675
    exact (inferInstance))
  have h677 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h677
  have h678 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h678
  have _h676 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic63 _ _ _ fact20 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact284 : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact74 fact140 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact285 : RegularSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact70 fact133 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact286 : T1Space (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact112 Shared00.fact112 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact287 : T1Space ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact77 fact286 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact288 : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have h691 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h691
  have _h690 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h691
    exact (inferInstance))
  have h693 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h693
  have h694 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h694
  have _h692 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic63 _ _ _ fact55 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact289 : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  propLogic113 _ _ _ _ _ fact284 fact285 fact287 fact288 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact290 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic47 _ _ _ Shared03.fact52 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact291 : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogic86 _ _ _ Shared03.fact59 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact292 : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have h703 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h703
  have _h702 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h703
    exact (inferInstance))
  have h705 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h705
  have h706 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h706
  have _h704 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic43 _ _ _ fact131 («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact293 : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact65 fact244 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact294 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic58 _ _ _ Shared03.fact67 fact31 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact295 : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogic43 _ _ _ fact33 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact296 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact93 Shared00.fact93 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact297 : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact63 fact296 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact298 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
private theorem fact299 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
private theorem fact300 : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact42 fact299 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact301 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic163 _ _ _ _ _ Shared03.fact44 fact40 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact302 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact39 fact298 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact303 : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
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
  propLogic86 _ _ _ Shared03.fact71 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact304 : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact72 fact49 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact305 : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have h738 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h738
  have _h737 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h738
    exact (inferInstance))
  have h740 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h740
  have h741 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h741
  have _h739 : Nonempty (ℝ × ℝ) := inferInstance
  propLogic63 _ _ _ fact52 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h743 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * - 
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h733 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) fact304 fact305 h743
  exact h733
private theorem fact307 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic164 _ _ _ _ _ _ _ _ Shared03.fact44 fact57 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact308 : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact56 fact62 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact309 : CompletelyNormalSpace ((Bool) × (ℝ × ℝ)) :=
  have h751 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h751
  have _h750 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h751
    exact (inferInstance))
  propLogic90 _ _ _ Shared03.fact44 fact67 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact310 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic12 _ _ _ _ fact304 fact309 fact308 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact45 fact74 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact312 : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogic1 _ _ _ Shared03.fact73 fact76 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact313 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h760 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h760
  have h761 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h761
  have _h759 : Nonempty (ℝ × ℝ) := inferInstance
  have h763 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h763
  have _h762 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h763
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h767 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h767
  have h768 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h768
  have _h766 : Nonempty (ℝ × ℝ) := inferInstance
  have h770 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h770
  have _h769 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h770
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact315 : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact37 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact316 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact313 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact317 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact317 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact319 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact320 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact321 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact322 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact227 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact324 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact229 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact326 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact314 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact327 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact313 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact328 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact131 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact329 : RegularSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact133 Shared03.fact70 («conditional_rule.sum-regular» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact330 : WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact136 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact331 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact329 fact330 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact332 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact140 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact334 : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact335 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have h814 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h814
  have h815 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h815
  have _h813 : Nonempty (ℝ × ℝ) := inferInstance
  have h817 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h817
  have _h816 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h817
    exact (inferInstance))
  propLogic105 _ _ _ _ _ fact10 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact336 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact335 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact337 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic14 _ _ _ fact40 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact336 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact339 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact340 : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact49 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact341 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact52 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h832 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))
  have h827 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (Bool))) fact340 fact341 h832
  exact h827
private theorem fact343 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact344 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact57 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact345 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact62 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact346 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact68 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact74 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact348 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact76 Shared03.fact73 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact349 : PreconnectedSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact87 Shared00.fact87 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact350 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact86 Shared00.fact86 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact351 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic165 _ _ Shared00.fact91 Shared00.fact91 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact352 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact353 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact354 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic157 _ _ Shared00.fact90 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h856 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * - 
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h855 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) fact49 fact52 h856
  exact h855
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact32, fact36, fact38, fact39, fact45, fact46, fact48, fact54, fact53, fact56, fact61, fact64, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_true fact45) (dec_false fact46) (dec_false fact48) (dec_false fact54) (dec_false fact53) (dec_false fact56) (dec_true fact61) (dec_true fact64) (dec_true fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact75, fact77⟩, realises4⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨fact78, fact79, fact80, fact81, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact82, fact91, fact92, fact93, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact106, fact105, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact82) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact106) (dec_false fact105) (dec_false fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨fact111, fact112⟩, realises9⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨fact113, fact114, fact116, fact117, fact119, fact120, fact121, fact122, fact123, fact125, fact127, fact128, fact118, fact129, fact130, fact132, fact139, fact142, fact148, fact151, fact152, fact153, fact159, fact160, fact162, fact165, fact164, fact166, fact170, fact172, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false fact113) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact118) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_true fact139) (dec_true fact142) (dec_false fact148) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact159) (dec_false fact160) (dec_false fact162) (dec_false fact165) (dec_false fact164) (dec_false fact166) (dec_true fact170) (dec_true fact172) (dec_true fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨fact177, fact179⟩, realises21⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact180, fact181, fact182, fact183, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact184, fact193, fact194, fact195, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact209, fact208, fact210, fact211, fact212, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact184) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact208) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_true fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact214, fact215⟩, realises25⟩
-- 0010000000000000000000100000000: sum(plane, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℝ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℝ)))) := ⟨fact216, fact217, fact219, fact220, fact222, fact223, fact224, fact225, fact226, fact228, fact230, fact231, fact221, fact232, fact233, fact234, fact237, fact239, fact240, fact243, fact245, fact246, fact248, fact249, fact251, fact255, fact254, fact256, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  Core.mk_realises 4194308 (dec_false fact216) (dec_false fact217) (dec_true fact219) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact221) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact237) (dec_false fact239) (dec_false fact240) (dec_false fact243) (dec_false fact245) (dec_false fact246) (dec_true fact248) (dec_false fact249) (dec_false fact251) (dec_false fact255) (dec_false fact254) (dec_false fact256) (dec_false fact264) (dec_false fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194308 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact268, fact270⟩, realises63⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨fact271, fact272, fact273, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact289, fact290, fact291, fact292, fact293, fact284, fact294, fact295, fact297, fact300, fact301, fact302, fact303, fact306, fact305, fact288, fact307, fact308, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact284) (dec_false fact294) (dec_false fact295) (dec_true fact297) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact306) (dec_false fact305) (dec_false fact288) (dec_true fact307) (dec_true fact308) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact311, fact312⟩, realises73⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨fact313, fact314, fact315, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact317, fact326, fact327, fact328, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact342, fact341, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact317) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact342) (dec_false fact341) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_true fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨fact347, fact348⟩, realises76⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨fact349, fact350, fact37, fact351, fact352, fact8, fact10, fact12, fact14, fact227, fact229, fact20, fact5, fact353, fact354, fact131, fact244, fact140, fact31, fact33, fact296, fact299, fact40, fact298, fact250, fact355, fact52, fact55, fact57, fact62, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true fact349) (dec_true fact350) (dec_true fact37) (dec_false fact351) (dec_false fact352) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact227) (dec_false fact229) (dec_false fact20) (dec_false fact5) (dec_true fact353) (dec_false fact354) (dec_false fact131) (dec_true fact244) (dec_true fact140) (dec_false fact31) (dec_false fact33) (dec_true fact296) (dec_true fact299) (dec_true fact40) (dec_true fact298) (dec_false fact250) (dec_false fact355) (dec_false fact52) (dec_false fact55) (dec_true fact57) (dec_true fact62) (dec_true fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨fact74, fact76⟩, realises108⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
