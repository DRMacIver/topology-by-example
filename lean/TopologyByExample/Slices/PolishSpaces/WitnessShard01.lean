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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesExamples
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
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h8 : Nonempty (ℕ → ℕ) := inferInstance
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have h11 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h11
  have _h9 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic61 _ _ _ Shared01.fact43 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic62 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h25 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h26 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact70 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic62 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h31 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h32 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact76 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic62 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h37 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h38 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact77 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic62 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h43 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h44 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact78 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic62 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic54 _ _ Shared01.fact42 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic54 _ _ Shared01.fact42 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact19 : ¬(DiscreteTopology (sp1)) :=
  propLogic64 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h57 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h58 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic99 _ _ _ Shared02.fact71 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic62 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic65 _ _ Shared01.fact37 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(CompactSpace (sp1)) :=
  propLogic64 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared01.fact37 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact27 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact26 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared01.fact37 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact30 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic100 _ _ _ Shared03.fact126 Shared02.fact69 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic62 _ _ _ fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact33 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic67 _ _ _ _ Shared01.fact37 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic68 _ _ fact33 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic98 _ _ _ Shared02.fact61 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic69 _ _ _ fact34 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact37 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact124 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h94 : Nonempty (ℕ → ℕ) := inferInstance
  have h96 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h96
  have h97 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h97
  have _h95 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic75 _ _ _ fact2 fact37 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact40 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact46 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact41 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact131 Shared02.fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact122 Shared02.fact66 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic101 _ _ _ _ _ _ _ _ _ _ fact40 fact41 fact33 fact42 fact43 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact46 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact64 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact48 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact71 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact49 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic72 _ _ _ _ _ fact46 fact47 fact48 fact18 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact50 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic94 _ _ _ fact49 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact51 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact132 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact52 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ _ fact48 fact51 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
private theorem fact54 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic62 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h128 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h121 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact52 fact54 h128
  exact h121
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
private theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic62 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact58 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact59 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact58 fact46 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact60 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact61 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
private theorem fact62 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact60 fact61 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact63 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact64 : TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact109 Shared02.fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact65 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact63 fact64 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact66 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic51 _ _ Shared01.fact57 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact67 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact68 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact69 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact48 fact68 fact63 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact70 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact125 Shared02.fact46 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact71 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact72 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact73 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic12 _ _ _ _ fact51 fact72 fact64 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact74 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic63 _ _ _ fact69 fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact101 Shared02.fact52 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic63 _ _ _ fact47 fact75 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact77 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic63 _ _ _ fact40 fact41 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact78 : ¬(PreconnectedSpace (sp3)) :=
  have h171 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h171
  have _h170 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h173
  have _h172 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h173
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h177 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h177
  have _h176 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h179 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h179
  have _h178 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h179
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact80 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ Shared02.fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact81 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact80 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact82 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic64 _ _ _ fact81 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact78 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact84 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact39 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact85 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact16 fact84 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact86 : T1Space (sp3) :=
  propLogic63 _ _ _ fact85 Shared01.fact74 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact88 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic64 _ _ _ fact87 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact89 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic27 _ _ _ fact86 fact88 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact90 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact91 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic64 _ _ _ fact90 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact92 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact94 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic64 _ _ _ fact94 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact96 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact96 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic64 _ _ _ fact97 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact99 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ Shared02.fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact100 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact99 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact101 : ¬(DiscreteTopology (sp3)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact102 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact103 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact104 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact105 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact106 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact17 fact105 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact107 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic63 _ _ _ fact106 Shared01.fact54 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact108 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact79 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact110 : ¬(CompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact111 : RegularSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact112 : RegularSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact14 fact111 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact113 : RegularSpace (sp3) :=
  propLogic63 _ _ _ fact112 Shared01.fact69 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact114 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact115 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact5 fact114 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact116 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic63 _ _ _ fact115 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact117 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact113 fact116 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact118 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact119 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact13 fact118 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact120 : SigmaCompactSpace (sp3) :=
  propLogic63 _ _ _ fact119 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact121 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic62 _ _ _ Shared01.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact122 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic74 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h267 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h267
  have _h266 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h269 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h269
  have _h268 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h269
    exact (inferInstance))
  propLogic75 _ _ _ fact81 Shared01.fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact124 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact123 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact125 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact126 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact41 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact127 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact128 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact129 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact128 fact99 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact130 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h286 : Nonempty (ℕ → Bool) := inferInstance
  propLogic89 _ _ _ _ _ _ fact125 fact126 fact127 fact84 fact129 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared00.fact12 fact130 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact132 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact131 Shared01.fact48 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic73 _ _ _ Shared01.fact70 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact135 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact22 fact127 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact136 : SecondCountableTopology (sp3) :=
  propLogic63 _ _ _ fact135 Shared01.fact71 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic64 _ _ _ fact137 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h303 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h294 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact136 fact138 h303
  exact h294
private theorem fact140 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact141 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact18 fact140 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact142 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic63 _ _ _ fact141 Shared01.fact51 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact143 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact144 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact19 fact143 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic63 _ _ _ fact144 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact146 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact147 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact23 fact146 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact148 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic63 _ _ _ fact147 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact149 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h326 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h325 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact149 h326
    exact h325
private theorem fact151 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact127 fact150 fact146 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact152 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact44 fact151 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic63 _ _ _ fact152 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact4 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact155 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact6 fact154 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic63 _ _ _ fact155 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact157 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact35 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact158 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact40 fact157 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic63 _ _ _ fact158 Shared01.fact46 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact160 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h343 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h344 : Nonempty (ℕ → Bool) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h347 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h348 : Nonempty (ℕ → Bool) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact160 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic27 _ _ _ fact85 fact87 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact164 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact165 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact166 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact3 fact125 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact167 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact112 fact115 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact168 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact169 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact170 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact171 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact168 fact169 fact118 fact170 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact172 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ fact171 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact173 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic69 _ _ _ Shared00.fact30 fact129 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact174 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ Shared02.fact30 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  have _h375 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h376 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 fact174 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact177 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → Bool))))
private theorem fact178 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ _ _ fact126 fact154 fact127 fact99 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact179 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic73 _ _ _ fact178 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact180 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ Shared00.fact3 fact125 Shared00.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact181 : ¬(PreconnectedSpace (sp2)) :=
  have h390 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h390
  have _h389 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h392 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h392
  have _h391 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h392
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h396 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h396
  have _h395 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h398 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h398
  have _h397 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h398
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact183 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic64 _ _ _ fact81 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact184 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact181 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact185 : T1Space (sp2) :=
  propLogic63 _ _ _ fact85 Shared02.fact39 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic64 _ _ _ fact87 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic27 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact188 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic64 _ _ _ fact90 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact189 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic64 _ _ _ fact94 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact191 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic64 _ _ _ fact97 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact192 : ¬(DiscreteTopology (sp2)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic64 _ _ _ fact102 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact194 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic63 _ _ _ fact106 Shared02.fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact195 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact182 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact196 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact197 : CompactSpace (sp2) :=
  propLogic63 _ _ _ fact166 Shared02.fact7 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact198 : RegularSpace (sp2) :=
  propLogic63 _ _ _ fact112 Shared02.fact32 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact199 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic63 _ _ _ fact115 Shared02.fact44 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact200 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact201 : SigmaCompactSpace (sp2) :=
  propLogic63 _ _ _ fact119 Shared02.fact36 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ Shared02.fact29 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact203 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic74 _ _ _ Shared02.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact204 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h444 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h444
  have _h443 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h446 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h446
  have _h445 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h446
    exact (inferInstance))
  propLogic75 _ _ _ fact81 Shared02.fact28 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact204 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact206 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact131 Shared02.fact16 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact205 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact208 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic73 _ _ _ Shared02.fact33 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact209 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ fact166 Shared02.fact7 fact180 («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic64 _ _ _ fact137 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact211 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic63 _ _ _ fact141 Shared02.fact19 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact212 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact144 Shared02.fact20 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact213 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact147 Shared02.fact18 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact214 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic63 _ _ _ fact152 Shared02.fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact215 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic63 _ _ _ fact155 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact216 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic63 _ _ _ fact158 Shared02.fact35 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact217 : ¬(PreconnectedSpace (sp4)) :=
  have h474 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h474
  have h475 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h475
  have _h473 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h477 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h477
  have _h476 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h477
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h481 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h481
  have h482 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h482
  have _h480 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h484 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h484
  have _h483 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h484
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact219 : LocallyConnectedSpace (sp4) :=
  propLogic52 _ _ _ fact37 Shared01.fact61 («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact217 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact221 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic49 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic49 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact224 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic49 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact225 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic49 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic49 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h504 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h505 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact73 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic49 _ _ _ fact227 («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact229 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h510 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic103 _ _ Shared03.fact113 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact230 : ¬(DiscreteTopology (sp4)) :=
  propLogic49 _ _ _ fact229 («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic49 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact232 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact218 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact234 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h521 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h522 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic98 _ _ _ Shared02.fact51 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact235 : ¬(CompactSpace (sp4)) :=
  propLogic49 _ _ _ fact234 («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact236 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact128 Shared02.fact47 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact237 : RegularSpace (sp4) :=
  propLogic52 _ _ _ fact236 Shared01.fact69 («conditional_rule.sum-regular» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact238 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact139 Shared02.fact49 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact239 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic52 _ _ _ fact238 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact240 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact237 fact239 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact241 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact120 Shared02.fact63 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact242 : SigmaCompactSpace (sp4) :=
  propLogic52 _ _ _ fact241 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact243 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic49 _ _ _ fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact244 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic90 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h545 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h545
  have h546 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h546
  have _h544 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have h548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h548
  have _h547 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h548
    exact (inferInstance))
  propLogic104 _ _ _ _ _ fact10 Shared01.fact67 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ fact41 Shared01.fact46 fact35 Shared01.fact35 fact43 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact248 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact246 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact249 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h558 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h559 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic99 _ _ _ Shared02.fact72 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact250 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic58 _ _ _ fact249 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact251 : SecondCountableTopology (sp4) :=
  propLogic52 _ _ _ fact51 Shared01.fact71 («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact252 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic49 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h567 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h562 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact251 fact252 h567
  exact h562
private theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic49 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact255 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact61 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact256 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact64 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact257 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic52 _ _ _ fact73 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact258 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic52 _ _ _ fact75 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact259 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic52 _ _ _ fact41 Shared01.fact46 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact260 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h581 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h583 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h583
  have _h582 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h583
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact43 («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact261 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h586 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h588 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h588
  have _h587 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h588
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact44 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact262 : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact35 Shared01.fact61 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact263 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  propLogic92 _ _ _ Shared00.fact27 Shared01.fact42 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact264 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (ℕ))))
private theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h597 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h599
  have _h598 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h599
    exact (inferInstance))
  propLogic64 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact266 : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h602 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h604 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h604
  have _h603 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h604
    exact (inferInstance))
  propLogic64 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact267 : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h607 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h609 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h609
  have _h608 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h609
    exact (inferInstance))
  propLogic64 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact268 : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h612 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h614 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h614
  have _h613 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h614
    exact (inferInstance))
  propLogic64 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h617 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h619 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h619
  have _h618 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h619
    exact (inferInstance))
  propLogic64 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact270 : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have h623 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h623
  have _h622 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h623
    exact (inferInstance))
  propLogic93 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem fact271 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h626 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h628 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h628
  have _h627 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h628
    exact (inferInstance))
  propLogic94 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact272 : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h631 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h633 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h633
  have _h632 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h633
    exact (inferInstance))
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared01.fact39 Shared01.fact67 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact273 : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact274 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact275 : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h640 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h642 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h642
  have _h641 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h642
    exact (inferInstance))
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact276 : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact33 Shared01.fact62 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact277 : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact13 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogic69 _ _ _ Shared00.fact36 Shared01.fact63 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact280 : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact29 Shared01.fact59 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact281 : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact2 Shared01.fact34 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact282 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogic107 _ _ _ _ _ Shared00.fact12 Shared01.fact35 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem fact283 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact0 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem fact284 : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h661 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h663 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h663
  have _h662 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h663
    exact (inferInstance))
  propLogic94 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact285 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h666 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h668 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h668
  have _h667 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h668
    exact (inferInstance))
  propLogic97 _ _ _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact286 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h671 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h673
  have _h672 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h673
    exact (inferInstance))
  propLogic94 _ _ _ Shared00.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem fact287 : RegularSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact14 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact288 : T1Space ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact16 Shared01.fact74 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact289 : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogic3 _ _ _ _ _ fact277 fact287 fact288 fact272 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem fact290 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact291 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact23 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact292 : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact22 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact293 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have h690 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h690
  have _h689 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h690
    exact (inferInstance))
  propLogic60 _ _ _ Shared01.fact35 Shared00.fact8 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem fact294 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic12 _ _ _ _ fact292 fact293 fact291 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem fact295 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact6 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact296 : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact40 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact297 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h698 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h700 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h700
  have _h699 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h700
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact298 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h703 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h705 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h705
  have _h704 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h705
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact299 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact35 Shared01.fact61 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact300 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact297 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact301 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact16 Shared01.fact74 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact302 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact303 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic27 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact304 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact305 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact306 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact307 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact308 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact309 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact310 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact17 Shared01.fact54 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact311 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact298 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact312 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact313 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic62 _ _ _ Shared01.fact37 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact314 : RegularSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact14 Shared01.fact69 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ)))
private theorem fact315 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact5 Shared01.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact316 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (ℕ))))
private theorem fact317 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact13 Shared01.fact72 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact318 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact319 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic74 _ _ _ Shared01.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h750 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h752 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h752
  have _h751 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h752
    exact (inferInstance))
  propLogic70 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared01.fact67 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact320 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact322 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact12 Shared01.fact48 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic14 _ _ fact321 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact324 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic94 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact325 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact22 Shared01.fact71 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h767 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h762 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact325 fact326 h767
  exact h762
private theorem fact328 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact18 Shared01.fact51 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact329 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact19 Shared01.fact52 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact330 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact23 Shared01.fact50 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact44 Shared01.fact76 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact6 Shared01.fact38 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact333 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic63 _ _ _ Shared00.fact40 Shared01.fact46 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact334 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h781 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h783 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h783
  have _h782 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h783
    exact (inferInstance))
  propLogic50 _ _ _ Shared02.fact12 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact335 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h786 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h788 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h788
  have _h787 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h788
    exact (inferInstance))
  propLogic50 _ _ _ Shared02.fact13 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact336 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact35 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic108 _ _ _ Shared00.fact27 Shared02.fact11 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact339 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h797 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h799 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h799
  have _h798 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h799
    exact (inferInstance))
  propLogic49 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact340 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h802 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h804 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h804
  have _h803 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h804
    exact (inferInstance))
  propLogic49 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact341 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h807 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h809 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h809
  have _h808 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h809
    exact (inferInstance))
  propLogic49 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact342 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h812 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h814 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h814
  have _h813 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h814
    exact (inferInstance))
  propLogic49 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h817 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h819 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h819
  have _h818 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h819
    exact (inferInstance))
  propLogic49 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact344 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have h823 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h823
  have _h822 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h823
    exact (inferInstance))
  propLogic93 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact345 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h826 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h828 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h828
  have _h827 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h828
    exact (inferInstance))
  propLogic58 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact346 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h831 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h833 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h833
  have _h832 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h833
    exact (inferInstance))
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared02.fact15 Shared02.fact30 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact347 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic49 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact348 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic58 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact349 : CompactSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact3 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact350 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact33 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact351 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact13 Shared02.fact36 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact352 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic55 _ _ _ Shared00.fact36 Shared02.fact29 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact353 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic49 _ _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact354 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact29 Shared02.fact25 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact355 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact2 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact356 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic110 _ _ _ _ _ Shared00.fact12 Shared02.fact3 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact357 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact0 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact358 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h858 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h860 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h860
  have _h859 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h860
    exact (inferInstance))
  propLogic58 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact359 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h863 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h865 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h865
  have _h864 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h865
    exact (inferInstance))
  propLogic111 _ _ _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact360 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h868 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h870 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h870
  have _h869 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h870
    exact (inferInstance))
  propLogic58 _ _ _ Shared00.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact361 : RegularSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact14 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact362 : T1Space ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact16 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact363 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic3 _ _ _ _ _ fact351 fact361 fact362 fact346 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact364 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact365 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact23 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact366 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact22 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact367 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have h887 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h887
  have _h886 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h887
    exact (inferInstance))
  propLogic60 _ _ _ Shared02.fact3 Shared00.fact8 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact368 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic12 _ _ _ _ fact366 fact367 fact365 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact369 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact6 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact370 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic38 _ _ _ Shared00.fact40 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact371 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h895 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h897 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h897
  have _h896 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h897
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact372 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h900 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h902 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h902
  have _h901 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h902
    exact (inferInstance))
  propLogic48 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact373 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact35 Shared02.fact28 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact374 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact371 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact375 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact16 Shared02.fact39 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact376 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact377 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic27 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact378 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact379 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact380 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact381 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact382 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact383 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact384 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact17 Shared02.fact22 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact385 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact372 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact386 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact387 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact3 Shared02.fact7 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact388 : RegularSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact14 Shared02.fact32 («conditional_rule.sum-regular» (X := (Circle)) (Y := (Bool)))
private theorem fact389 : WeaklyLocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact5 Shared02.fact44 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact390 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact388 fact389 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (Bool))))
private theorem fact391 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact13 Shared02.fact36 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact392 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact393 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic90 _ _ _ Shared02.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact394 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h947 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h949 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h949
  have _h948 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h949
    exact (inferInstance))
  propLogic56 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact30 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact395 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact394 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact396 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic38 _ _ _ Shared00.fact12 Shared02.fact16 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact397 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic14 _ _ fact395 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact398 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic58 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact399 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic112 _ _ _ _ _ Shared00.fact3 Shared02.fact7 Shared00.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact400 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact401 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact18 Shared02.fact19 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact402 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact19 Shared02.fact20 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact403 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact23 Shared02.fact18 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact404 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact44 Shared02.fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact405 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact6 Shared02.fact4 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact406 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic52 _ _ _ Shared00.fact40 Shared02.fact35 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact407 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ Shared00.fact46 Shared00.fact61 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact408 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact407 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact409 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_hasCountableDispersionSet
private theorem fact410 : LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ Shared00.fact50 Shared00.fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact411 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact412 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact411 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact413 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic24 _ _ _ _ _ Shared00.fact55 Shared00.fact74 Shared00.fact51 fact411 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact414 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact412 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact415 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_embeddableInRealLine
private theorem fact416 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic3 _ _ _ _ _ Shared00.fact66 Shared00.fact50 Shared00.fact60 fact409 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact417 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact418 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ _ _ fact417 Shared00.fact74 Shared00.fact50 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact419 : PerfectlyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ Shared00.fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact420 : CompletelyNormalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact421 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic12 _ _ _ _ Shared00.fact74 fact420 fact418 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact422 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact107 Shared02.fact54 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact423 : PreconnectedSpace (sp0) :=
  propLogic38 _ _ _ fact422 Shared00.fact120 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact424 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact106 Shared02.fact53 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact425 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic38 _ _ _ fact424 Shared00.fact119 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact426 : LocallyConnectedSpace (sp0) :=
  propLogic38 _ _ _ fact37 Shared00.fact140 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact427 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
private theorem fact428 : ¬(Subsingleton (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have h1012 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1012
  have h1013 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1013
  have _h1011 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  propLogic7 _ _ fact427 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact429 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic108 _ _ _ fact428 Shared00.fact127 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact430 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact429 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact431 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h1020 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1020
  have h1021 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1021
  have _h1019 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1022 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact8 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact432 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h1026 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1026
  have h1027 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1027
  have _h1025 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1028 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact10 («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact433 : ¬(TotallySeparatedSpace (sp0)) :=
  have h1032 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1032
  have h1033 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1033
  have _h1031 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1034 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact12 («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact434 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h1038 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1038
  have h1039 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1039
  have _h1037 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1040 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact14 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact435 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h1044 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1044
  have h1045 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1045
  have _h1043 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1046 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact227 («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact436 : ¬(DiscreteTopology (sp0)) :=
  have _h1049 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic93 _ _ fact229 («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact437 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h1053 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1053
  have h1054 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1054
  have _h1052 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1055 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic58 _ _ _ fact20 («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact438 : BaireSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact439 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact134 Shared02.fact59 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact440 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h1063 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1063
  have h1064 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1064
  have _h1062 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1065 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ _ _ fact438 fact439 fact35 Shared00.fact146 («conditional_rule.product-cds-polish-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact441 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem fact442 : ContractibleSpace (sp0) :=
  propLogic52 _ _ _ fact441 Shared00.fact118 («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact443 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic58 _ _ _ fact427 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact444 : ¬(CompactSpace (sp0)) :=
  have h1073 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1073
  have h1074 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1074
  have _h1072 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1075 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic49 _ _ _ fact234 («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact445 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h1080 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1080
  have h1081 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1081
  have _h1079 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1082 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared00.fact148 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact446 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact445 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact447 : ¬(SigmaCompactSpace (sp0)) :=
  have h1087 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1087
  have h1088 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1088
  have _h1086 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1089 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ _ _ Shared00.fact113 («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact448 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact31 Shared00.fact141 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact449 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic49 _ _ _ fact35 («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact450 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared03.fact133 Shared02.fact58 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact451 : T2Space (sp0) :=
  propLogic38 _ _ _ fact450 Shared00.fact145 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact452 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic96 _ _ _ _ fact451 fact446 fact448 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact453 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact452 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact454 : SecondCountableTopology (sp0) :=
  propLogic38 _ _ _ fact51 Shared00.fact124 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact455 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic38 _ _ _ fact75 Shared00.fact111 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact456 : BaireSpace (sp0) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact457 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic24 _ _ _ _ _ fact423 fact454 fact456 fact452 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact458 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact453 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact459 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h1115 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1115
  have h1116 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1116
  have _h1114 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1117 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic58 _ _ _ fact249 («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact460 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h1122 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1122
  have h1123 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1123
  have _h1121 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1124 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic108 _ _ _ fact8 Shared00.fact142 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1126 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h1119 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact454 fact460 h1126
  exact h1119
private theorem fact462 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h1129 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1129
  have h1130 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1130
  have _h1128 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1131 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic58 _ _ _ fact56 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact463 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h1135 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1135
  have h1136 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1136
  have _h1134 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1137 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared00.fact133 («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact464 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h1141 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1141
  have h1142 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1142
  have _h1140 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1143 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared00.fact131 («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact465 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h1147 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1147
  have h1148 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h1148
  have _h1146 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  have _h1149 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic114 _ _ _ Shared00.fact130 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact466 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic38 _ _ _ fact41 Shared00.fact122 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact467 : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic108 _ _ _ Shared03.fact112 Shared02.fact60 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact468 : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact469 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact470 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact469 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact471 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic14 _ _ fact470 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h1162 : (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * - 
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))
  have h1161 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact51 fact53 h1162
  exact h1161
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact32, fact36, fact38, fact39, fact44, fact45, fact50, fact55, fact54, fact57, fact62, fact65, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact44) (dec_false fact45) (dec_false fact50) (dec_false fact55) (dec_false fact54) (dec_false fact57) (dec_true fact62) (dec_true fact65) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨fact76, fact77⟩, realises2⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact78, fact79, fact82, fact83, fact89, fact88, fact91, fact93, fact95, fact98, fact101, fact103, fact107, fact108, fact109, fact110, fact117, fact120, fact121, fact122, fact123, fact124, fact132, fact133, fact134, fact139, fact138, fact142, fact145, fact148, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact78) (dec_false fact79) (dec_false fact82) (dec_false fact83) (dec_false fact89) (dec_false fact88) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact98) (dec_false fact101) (dec_false fact103) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact117) (dec_true fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact139) (dec_false fact138) (dec_true fact142) (dec_true fact145) (dec_true fact148) (dec_true fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact156, fact159⟩, realises61⟩
-- 0000000000001001110000100001111: sum(circle, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) := ⟨fact160, fact161, fact81, fact162, fact163, fact87, fact90, fact92, fact94, fact97, fact100, fact102, fact106, fact164, fact165, fact166, fact167, fact119, fact172, fact173, fact175, fact176, fact131, fact177, fact179, fact180, fact137, fact141, fact144, fact147, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  Core.mk_realises 2017693696 (dec_false fact160) (dec_false fact161) (dec_false fact81) (dec_false fact162) (dec_false fact163) (dec_false fact87) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact97) (dec_false fact100) (dec_false fact102) (dec_true fact106) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_true fact167) (dec_true fact119) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_true fact131) (dec_false fact177) (dec_false fact179) (dec_false fact180) (dec_false fact137) (dec_true fact141) (dec_true fact144) (dec_true fact147) (dec_true fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017693696 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact155, fact158⟩, realises64⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact181, fact182, fact183, fact184, fact187, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact187) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact215, fact216⟩, realises67⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨fact217, fact218, fact219, fact220, fact222, fact223, fact224, fact225, fact226, fact228, fact230, fact231, fact221, fact232, fact233, fact235, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact250, fact253, fact252, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact221) (dec_false fact232) (dec_false fact233) (dec_false fact235) (dec_true fact240) (dec_true fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_false fact253) (dec_false fact252) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨fact258, fact259⟩, realises121⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact289, fact290, fact291, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨fact295, fact296⟩, realises135⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact297, fact298, fact299, fact300, fact303, fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact327, fact326, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact303) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact327) (dec_false fact326) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact332, fact333⟩, realises140⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact363, fact364, fact365, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_true fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact369, fact370⟩, realises144⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact371, fact372, fact373, fact374, fact377, fact376, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact377) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact390) (dec_true fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact405, fact406⟩, realises148⟩
-- 1100000000001111110000000001111: closed-infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom) ∧ (ContractibleSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom) ∧ (CompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (LocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedInfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedInfiniteBroom) := ⟨Shared00.fact55, Shared00.fact68, Shared00.fact57, fact407, fact408, Shared00.fact76, Shared00.fact69, Shared00.fact77, Shared00.fact78, Shared00.fact72, Shared00.fact58, Shared00.fact70, fact409, Shared00.fact56, Shared00.fact54, Shared00.fact47, fact410, Shared00.fact66, Shared00.fact67, Shared00.fact62, fact411, fact412, fact413, fact414, Shared00.fact71, Shared00.fact65, fact415, fact416, fact417, fact418, fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (TopologyByExample.ClosedInfiniteBroom) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared00.fact55) (dec_true Shared00.fact68) (dec_false Shared00.fact57) (dec_false fact407) (dec_false fact408) (dec_false Shared00.fact76) (dec_false Shared00.fact69) (dec_false Shared00.fact77) (dec_false Shared00.fact78) (dec_false Shared00.fact72) (dec_false Shared00.fact58) (dec_false Shared00.fact70) (dec_true fact409) (dec_true Shared00.fact56) (dec_true Shared00.fact54) (dec_true Shared00.fact47) (dec_true fact410) (dec_true Shared00.fact66) (dec_false Shared00.fact67) (dec_false Shared00.fact62) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false Shared00.fact71) (dec_false Shared00.fact65) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedInfiniteBroom), inferInstance, ⟨Shared00.fact53, Shared00.fact75⟩, realises165⟩
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨fact423, fact425, fact426, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact440, fact442, fact443, fact444, fact446, fact447, fact448, fact449, fact452, fact453, fact457, fact458, fact459, fact461, fact460, fact462, fact463, fact464, fact465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true fact423) (dec_true fact425) (dec_true fact426) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact440) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact452) (dec_false fact453) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact461) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact455, fact466⟩, realises171⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨fact422, fact424, fact37, fact467, fact468, fact8, fact10, fact12, fact14, fact227, fact229, fact20, fact5, fact441, fact427, fact234, fact42, fact241, fact31, fact35, fact469, fact470, fact43, fact471, fact249, fact472, fact53, fact56, fact61, fact64, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true fact422) (dec_true fact424) (dec_true fact37) (dec_false fact467) (dec_false fact468) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact227) (dec_false fact229) (dec_false fact20) (dec_false fact5) (dec_true fact441) (dec_false fact427) (dec_false fact234) (dec_true fact42) (dec_true fact241) (dec_false fact31) (dec_false fact35) (dec_false fact469) (dec_false fact470) (dec_false fact43) (dec_false fact471) (dec_false fact249) (dec_false fact472) (dec_false fact53) (dec_false fact56) (dec_true fact61) (dec_true fact64) (dec_true fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨fact75, fact41⟩, realises176⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
