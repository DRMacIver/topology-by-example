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
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCore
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp1 := (TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp4 := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp6 := (Circle) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := (Unit) ⊕ (TopologyByExample.RigidSquare)
private theorem fact0 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have _h2 : Nonempty (ℝ × ℝ) := inferInstance
  have _h5 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h9
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have _h8 : Nonempty (ℝ × ℝ) := inferInstance
  have _h11 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic63 _ _ _ Shared01.fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h25 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h26 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact138 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h31 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h32 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact137 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact11 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h37 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h38 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact139 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact13 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h43 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h44 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact142 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact15 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact19 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h57 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h58 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic207 _ _ Shared03.fact129 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact22 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact27 : ¬(WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact26 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact28 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact30 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic52 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic201 _ _ Shared03.fact128 Shared03.fact128 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic199 _ _ Shared03.fact119 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
private theorem fact34 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic69 _ _ _ _ Shared01.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic70 _ _ fact34 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact36 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic57 _ _ _ fact33 fact35 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact37 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact126 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h95 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h95
  have h96 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h96
  have _h94 : Nonempty (ℝ × ℝ) := inferInstance
  have _h97 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic195 _ _ _ fact37 fact2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact40 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
private theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact42 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact14 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact43 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact32 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact44 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h109 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic73 _ _ _ _ _ fact41 fact42 fact43 fact34 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact45 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic31 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact47 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact48 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact47 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact49 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic117 _ _ _ fact48 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact50 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact134 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact51 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact52 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact50 fact51 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
private theorem fact54 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h127 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h118 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) fact52 fact54 h127
  exact h118
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
private theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic51 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact58 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
private theorem fact59 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact60 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact59 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact61 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact62 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact58 fact61 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact63 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact111 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
private theorem fact64 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact65 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact63 fact64 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact66 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact127 Shared03.fact127 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact67 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
private theorem fact68 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
private theorem fact69 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic13 _ _ _ _ fact50 fact68 fact63 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
private theorem fact70 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact25 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact71 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact72 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact73 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ _ fact51 fact72 fact64 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact74 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact69 fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact103 Shared03.fact103 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact75 fact41 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact77 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact133 Shared03.fact133 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact78 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic54 _ _ _ fact77 fact42 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact79 : ¬(PreconnectedSpace (sp1)) :=
  have _h171 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h172 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact80 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h175 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h176 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact81 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic66 _ _ _ Shared01.fact135 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact82 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact83 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact84 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic64 _ _ _ fact83 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact85 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact86 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact87 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact86 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact88 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact89 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact88 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact90 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact91 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic64 _ _ _ fact90 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact92 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact95 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ fact94 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact96 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact97 : ¬(DiscreteTopology (sp1)) :=
  propLogic64 _ _ _ fact96 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact98 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact99 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic64 _ _ _ fact98 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact100 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact102 : ¬(CompactSpace (sp1)) :=
  propLogic66 _ _ _ Shared01.fact120 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact103 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic66 _ _ _ Shared01.fact119 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact104 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact105 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic55 _ _ Shared01.fact150 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact106 : SigmaCompactSpace (sp1) :=
  propLogic65 _ _ _ Shared01.fact141 fact105 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact107 : T2Space (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact169 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact108 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact156 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact109 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact110 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact111 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact107 fact109 fact105 fact110 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact112 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact111 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact113 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic137 _ _ _ Shared01.fact134 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact114 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic194 _ _ _ Shared01.fact175 Shared01.fact160 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h243 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h244 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic76 _ _ _ Shared01.fact135 fact114 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact117 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact183 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact118 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic166 _ _ _ _ _ _ _ Shared01.fact139 fact117 Shared01.fact121 Shared01.fact130 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact120 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact121 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic74 _ _ _ fact120 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact122 : SecondCountableTopology (sp1) :=
  propLogic65 _ _ _ Shared01.fact139 fact117 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact123 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact124 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic64 _ _ _ fact123 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h261 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h256 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact122 fact124 h261
  exact h256
private theorem fact126 : RegularSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact153 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact127 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact152 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact128 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact129 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact130 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact131 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact117 fact129 fact130 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact132 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact117 fact126 fact131 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact133 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact134 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic64 _ _ _ fact133 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact135 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact132 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact136 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact131 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact137 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact130 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact138 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic65 _ _ _ Shared01.fact123 fact108 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact139 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact184 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact140 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic65 _ _ _ Shared01.fact140 fact139 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact141 : ¬(PreconnectedSpace (sp0)) :=
  have h292 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h292
  have h293 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h293
  have _h291 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h294 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact142 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h298 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h298
  have h299 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h299
  have _h297 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h300 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact143 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact135 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact144 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact145 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact37 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact146 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact147 : T1Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact148 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact149 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact150 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact151 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h321 : Nonempty (ℕ → Bool) := inferInstance
  have _h322 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ _ fact146 fact147 fact150 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact152 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic66 _ _ _ fact151 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact153 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact152 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact154 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h328 : Nonempty (ℕ → Bool) := inferInstance
  have _h329 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic66 _ _ _ fact154 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact156 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h334 : Nonempty (ℕ → Bool) := inferInstance
  have _h335 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact157 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic66 _ _ _ fact156 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact158 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h340 : Nonempty (ℕ → Bool) := inferInstance
  have _h341 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact159 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic66 _ _ _ fact158 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact160 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h346 : Nonempty (ℕ → Bool) := inferInstance
  have _h347 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic66 _ _ _ fact160 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h354 : Nonempty (ℕ → Bool) := inferInstance
  have _h355 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact162 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic66 _ _ _ fact163 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact165 : ¬(DiscreteTopology (sp0)) :=
  propLogic64 _ _ _ Shared01.fact130 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact166 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have _h363 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic117 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic66 _ _ _ fact166 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact168 : ¬(ContractibleSpace (sp0)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic8 _ _ fact141 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact170 : ¬(CompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact120 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact171 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact119 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact172 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact173 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact174 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact173 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact175 : SigmaCompactSpace (sp0) :=
  propLogic65 _ _ _ fact174 Shared01.fact141 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact176 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared01.fact136 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact177 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic75 _ _ _ Shared01.fact134 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact178 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h388 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h388
  have h389 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h389
  have _h387 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h390 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic118 _ _ _ _ _ fact156 Shared01.fact145 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact179 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact180 : SecondCountableTopology (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact181 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact180 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact182 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic221 _ _ _ _ _ _ _ fact181 Shared01.fact139 Shared01.fact121 Shared01.fact130 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact183 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact184 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic74 _ _ _ Shared01.fact138 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact185 : SecondCountableTopology (sp0) :=
  propLogic65 _ _ _ fact181 Shared01.fact139 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact186 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h409 : Nonempty (ℕ → Bool) := inferInstance
  have _h410 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic117 _ _ _ Shared03.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact187 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic66 _ _ _ fact186 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h413 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h404 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact185 fact187 h413
  exact h404
private theorem fact189 : CompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact40 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact190 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact78 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact191 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic121 _ _ _ _ _ _ _ _ fact189 fact190 Shared03.fact1 Shared03.fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact192 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic65 _ _ _ fact191 Shared01.fact129 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic122 _ _ _ _ _ _ _ _ fact189 fact190 Shared03.fact1 Shared03.fact22 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact194 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic65 _ _ _ fact193 Shared01.fact131 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact195 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact196 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact197 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact196 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact198 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic65 _ _ _ fact197 Shared01.fact127 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact199 : T2Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact200 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact41 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact201 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact202 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic123 _ _ _ _ _ _ _ _ fact189 fact199 fact201 Shared03.fact1 Shared03.fact18 Shared03.fact8 fact180 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact203 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact204 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic13 _ _ _ _ fact181 fact203 fact197 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact205 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic65 _ _ _ fact204 Shared01.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact206 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact145 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic65 _ _ _ fact206 Shared01.fact123 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact208 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact209 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic31 _ _ _ fact208 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact210 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic65 _ _ _ fact209 Shared01.fact140 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact211 : ¬(PreconnectedSpace (sp6)) :=
  have _h457 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h458 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact212 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h461 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h462 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact213 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic64 _ _ _ Shared01.fact135 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact215 : T1Space (sp6) :=
  propLogic65 _ _ _ Shared00.fact16 Shared01.fact144 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact216 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact217 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic26 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact218 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact219 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact221 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact41 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact222 : ¬(DiscreteTopology (sp6)) :=
  propLogic66 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact39 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact224 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic65 _ _ _ Shared00.fact17 Shared01.fact133 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact225 : ¬(ContractibleSpace (sp6)) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact226 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic8 _ _ fact211 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact227 : ¬(CompactSpace (sp6)) :=
  propLogic64 _ _ _ Shared01.fact120 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact228 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic64 _ _ _ Shared01.fact119 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact229 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact230 : SigmaCompactSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact13 Shared01.fact141 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact231 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic66 _ _ _ Shared00.fact38 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact232 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic75 _ _ _ Shared01.fact134 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h505 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h506 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic72 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared01.fact145 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact235 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic221 _ _ _ _ _ _ _ Shared00.fact22 Shared01.fact139 Shared01.fact121 Shared01.fact130 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact236 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact237 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact238 : SecondCountableTopology (sp6) :=
  propLogic65 _ _ _ Shared00.fact22 Shared01.fact139 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact239 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic66 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h521 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h516 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact238 fact239 h521
  exact h516
private theorem fact241 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact18 Shared01.fact129 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact242 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact19 Shared01.fact131 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact243 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact23 Shared01.fact127 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact244 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact46 Shared01.fact147 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact245 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact6 Shared01.fact123 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact246 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic65 _ _ _ Shared00.fact42 Shared01.fact140 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact247 : ¬(PreconnectedSpace (sp2)) :=
  have _h535 : Nonempty (ℕ → Bool) := inferInstance
  have _h536 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact248 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h539 : Nonempty (ℕ → Bool) := inferInstance
  have _h540 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact249 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact250 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic51 _ _ _ fact249 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact252 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
private theorem fact253 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact254 : T1Space (sp2) :=
  propLogic54 _ _ _ fact147 fact253 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact255 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
private theorem fact256 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact257 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
private theorem fact258 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h558 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic8 _ _ fact257 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ _ fact256 fact258 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact259 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact261 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic26 _ _ _ fact254 fact260 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact262 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact263 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact262 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact264 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact262 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic52 _ _ _ fact264 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact266 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
private theorem fact267 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
private theorem fact268 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic25 _ _ _ _ fact266 fact253 fact267 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact268 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact270 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact271 : ¬(DiscreteTopology (sp2)) :=
  propLogic51 _ _ _ fact149 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact272 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact273 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic52 _ _ _ fact272 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact274 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact275 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
private theorem fact276 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic54 _ _ _ fact274 fact275 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact277 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact278 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact247 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact279 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
private theorem fact280 : ¬(CompactSpace (sp2)) :=
  propLogic52 _ _ _ fact279 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact281 : RegularSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact282 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
private theorem fact283 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact284 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact285 : RegularSpace (sp2) :=
  propLogic54 _ _ _ fact281 fact284 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact286 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact287 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem fact288 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact289 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic54 _ _ _ fact286 fact288 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact290 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact285 fact289 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact291 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact292 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ fact291 fact288 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact293 : SigmaCompactSpace (sp2) :=
  propLogic54 _ _ _ fact173 fact292 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact294 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic89 _ _ _ _ _ fact199 fact146 fact173 fact294 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ fact295 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic15 _ _ _ _ fact297 fact253 fact258 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic57 _ _ _ fact150 fact298 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h628 : Nonempty (ℕ → Bool) := inferInstance
  have _h629 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ fact300 fact297 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact303 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact304 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
private theorem fact305 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic222 _ _ _ _ _ fact304 fact253 fact303 fact258 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact306 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h638 : Nonempty (ℕ → Bool) := inferInstance
  have _h639 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ fact208 fact303 fact300 fact297 fact305 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact307 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact308 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact190 fact145 fact180 fact149 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact309 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic60 _ _ _ fact308 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact310 : SecondCountableTopology (sp2) :=
  propLogic54 _ _ _ fact180 fact266 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic52 _ _ _ fact267 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h652 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h647 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact310 fact311 h652
  exact h647
private theorem fact313 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact314 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ _ _ _ fact292 fact284 fact253 fact275 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact315 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic54 _ _ _ fact313 fact314 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact316 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact317 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact318 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact316 fact317 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact319 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact317 fact266 fact284 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact320 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact196 fact319 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact321 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h672 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h671 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact321 h672
    exact h671
private theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact180 fact322 fact196 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact324 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact325 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact326 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic13 _ _ _ _ fact266 fact325 fact319 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact327 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic54 _ _ _ fact323 fact326 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact328 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic54 _ _ _ fact145 fact282 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact329 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic54 _ _ _ fact208 fact303 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact330 : ¬(PreconnectedSpace (sp4)) :=
  have _h686 : Nonempty Unit := inferInstance
  have _h687 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact331 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h690 : Nonempty Unit := inferInstance
  have _h691 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact332 : LocallyConnectedSpace (sp4) :=
  propLogic54 _ _ _ Shared02.fact95 Shared02.fact138 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact333 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact334 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic52 _ _ _ Shared02.fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact335 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact334 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact336 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact140 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact337 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact144 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact338 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact340 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact142 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact341 : ¬(DiscreteTopology (sp4)) :=
  propLogic52 _ _ _ Shared02.fact133 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact342 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact141 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact343 : ¬(ContractibleSpace (sp4)) :=
  propLogic7 _ _ fact331 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact344 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic8 _ _ fact330 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact345 : ¬(CompactSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact112 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact346 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact146 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact347 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact348 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact111 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact349 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact350 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic142 _ _ _ Shared02.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact351 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h732 : Nonempty Unit := inferInstance
  have _h733 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 Shared02.fact118 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact352 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact351 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact353 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h738 : Nonempty Unit := inferInstance
  have _h739 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact102 Shared02.fact120 Shared02.fact106 Shared02.fact118 Shared02.fact127 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact354 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact355 : TopologyByExample.RigidSpace (sp4) :=
  have _h744 : Nonempty Unit := inferInstance
  have _h745 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 Shared02.fact118 Shared02.fact98 Shared02.fact123 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact356 : SecondCountableTopology (sp4) :=
  propLogic54 _ _ _ Shared02.fact101 Shared02.fact122 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact357 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic52 _ _ _ Shared02.fact135 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h752 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h747 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact356 fact357 h752
  exact h747
private theorem fact359 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact132 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact360 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact131 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact361 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact129 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact362 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic52 _ _ _ Shared02.fact128 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact363 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic54 _ _ _ Shared02.fact84 Shared02.fact109 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact364 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic54 _ _ _ Shared02.fact102 Shared02.fact120 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact365 : ¬(PreconnectedSpace (sp7)) :=
  have _h766 : Nonempty Unit := inferInstance
  have _h767 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact366 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h770 : Nonempty Unit := inferInstance
  have _h771 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact367 : LocallyConnectedSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact95 Shared02.fact181 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact368 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact369 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic52 _ _ _ Shared02.fact157 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact369 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact371 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact372 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact183 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact373 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact187 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact189 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact169 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact376 : ¬(DiscreteTopology (sp7)) :=
  propLogic52 _ _ _ Shared02.fact170 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact377 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact184 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact378 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact366 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact379 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact365 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact380 : CompactSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact81 Shared02.fact148 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact381 : RegularSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact100 Shared02.fact173 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact382 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact108 Shared02.fact150 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact383 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact384 : SigmaCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact103 Shared02.fact178 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact385 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared02.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact386 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic142 _ _ _ Shared02.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact387 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h814 : Nonempty Unit := inferInstance
  have _h815 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 Shared02.fact155 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact388 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact389 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h820 : Nonempty Unit := inferInstance
  have _h821 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact102 Shared02.fact162 Shared02.fact106 Shared02.fact155 Shared02.fact171 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact390 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact388 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact391 : TopologyByExample.RigidSpace (sp7) :=
  have _h826 : Nonempty Unit := inferInstance
  have _h827 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 Shared02.fact155 Shared02.fact98 Shared02.fact165 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact392 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic217 _ _ _ _ _ Shared02.fact81 Shared02.fact148 Shared02.fact180 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact393 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic52 _ _ _ Shared02.fact176 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact394 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic52 _ _ _ Shared02.fact175 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact395 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact92 Shared02.fact172 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact396 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact89 Shared02.fact174 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact397 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact107 Shared02.fact188 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact84 Shared02.fact151 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact399 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic54 _ _ _ Shared02.fact102 Shared02.fact162 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact400 : ¬(PreconnectedSpace (sp3)) :=
  have _h846 : Nonempty Unit := inferInstance
  have _h847 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact401 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h850 : Nonempty Unit := inferInstance
  have _h851 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact402 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem fact403 : LocallyConnectedSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact95 fact402 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact405 : T1Space (sp3) :=
  propLogic54 _ _ _ Shared02.fact105 fact253 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact406 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic52 _ _ _ fact259 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact407 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic26 _ _ _ fact405 fact406 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact408 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic52 _ _ _ fact262 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact409 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic52 _ _ _ fact264 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact410 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic52 _ _ _ fact268 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact411 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic224 _ _ _ _ fact253 fact304 fact258 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic52 _ _ _ fact411 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact413 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact414 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact279 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact415 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ _ fact413 fact414 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact416 : ¬(DiscreteTopology (sp3)) :=
  propLogic52 _ _ _ fact415 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact417 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic52 _ _ _ fact272 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact418 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic54 _ _ _ Shared02.fact93 fact275 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact419 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact401 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact420 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact400 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact421 : ¬(CompactSpace (sp3)) :=
  propLogic52 _ _ _ fact279 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact422 : RegularSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact100 fact284 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact423 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact108 fact288 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact424 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact422 fact423 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact425 : SigmaCompactSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact103 fact292 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact426 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic51 _ _ _ Shared02.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact427 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic142 _ _ _ Shared02.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact428 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h904 : Nonempty Unit := inferInstance
  have _h905 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 fact297 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact429 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact430 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h910 : Nonempty Unit := inferInstance
  have _h911 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact102 fact303 Shared02.fact106 fact297 fact305 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact431 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact429 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact432 : TopologyByExample.RigidSpace (sp3) :=
  have _h916 : Nonempty Unit := inferInstance
  have _h917 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact106 fact297 Shared02.fact98 fact304 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact433 : SecondCountableTopology (sp3) :=
  propLogic54 _ _ _ Shared02.fact101 fact266 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact434 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic52 _ _ _ fact267 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h924 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h919 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact433 fact434 h924
  exact h919
private theorem fact436 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact90 fact314 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact437 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact92 fact317 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact438 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact89 fact319 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact439 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact107 fact326 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact440 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact84 fact282 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact441 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic54 _ _ _ Shared02.fact102 fact303 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact442 : ¬(PreconnectedSpace (sp5)) :=
  have _h938 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h939 : Nonempty Unit := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact443 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h942 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h943 : Nonempty Unit := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact444 : LocallyConnectedSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact169 Shared02.fact95 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact445 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact442 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact446 : T1Space (sp5) :=
  propLogic65 _ _ _ Shared03.fact156 Shared02.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact175 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic26 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact449 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact174 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact450 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact176 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact451 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact160 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact452 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact172 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact453 : ¬(DiscreteTopology (sp5)) :=
  propLogic66 _ _ _ Shared03.fact161 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact454 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact171 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact455 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic65 _ _ _ Shared03.fact165 Shared02.fact93 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact456 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact443 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact457 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact442 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact458 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact143 Shared02.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact459 : RegularSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact164 Shared02.fact100 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact460 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact173 Shared02.fact108 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact461 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact459 fact460 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact462 : SigmaCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact163 Shared02.fact103 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact463 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared02.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact464 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic75 _ _ _ Shared02.fact94 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact465 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h988 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h989 : Nonempty Unit := inferInstance
  propLogic72 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact149 Shared02.fact106 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact466 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact465 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact467 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h994 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h995 : Nonempty Unit := inferInstance
  propLogic225 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact155 Shared02.fact102 Shared03.fact149 Shared02.fact106 Shared03.fact162 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact468 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact466 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact469 : TopologyByExample.RigidSpace (sp5) :=
  have _h1000 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h1001 : Nonempty Unit := inferInstance
  propLogic226 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact149 Shared02.fact106 Shared03.fact157 Shared02.fact98 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact470 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic105 _ _ _ _ _ Shared03.fact143 Shared02.fact81 Shared03.fact153 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact471 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic66 _ _ _ Shared03.fact152 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact472 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact166 Shared02.fact90 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact473 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact167 Shared02.fact92 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact474 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact168 Shared02.fact89 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact475 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact177 Shared02.fact107 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact476 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact144 Shared02.fact84 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact477 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic65 _ _ _ Shared03.fact155 Shared02.fact102 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact478 : PreconnectedSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact109 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact479 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact108 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact480 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic227 _ _ Shared03.fact114 Shared03.fact114 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact481 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact482 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h1028 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h1029 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact132 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact483 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h1032 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic106 _ _ Shared03.fact115 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact484 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact485 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic207 _ _ Shared03.fact113 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact486 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1037 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h1038 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic199 _ _ Shared03.fact102 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact487 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact124 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact488 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact122 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact489 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic219 _ _ Shared03.fact118 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact490 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
private theorem fact491 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
private theorem fact492 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h1049 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h1050 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic207 _ _ Shared03.fact131 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h1053 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * - 
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h1052 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) fact50 fact53 h1053
  exact h1052
private theorem fact494 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic228 _ _ _ _ fact288 fact252 fact258 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact495 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic8 _ _ fact494 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact496 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact497 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic16 _ _ _ _ _ fact252 fact496 fact292 fact255 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact498 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact499 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic12 _ _ _ fact498 fact414 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact500 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact499 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact501 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic229 _ _ _ fact304 fact258 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact502 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic19 _ _ _ fact501 fact258 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h1073 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * - 
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h1072 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact266 fact267 h1073
  exact h1072
private theorem fact504 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared02.fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact505 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact506 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact507 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact508 : TopologyByExample.HasDispersionPoint Unit :=
  have _h1081 : Nonempty Unit := inferInstance
  propLogic2 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact509 : ZeroDimensionalSpace Unit :=
  propLogic0 _ _ Shared02.fact83 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact510 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared02.fact83 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact511 : T0Space Unit :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Unit)))
private theorem fact512 : TotallySeparatedSpace Unit :=
  propLogic28 _ _ _ fact509 fact511 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact513 : LocallyCompactSpace Unit :=
  propLogic30 _ _ _ fact504 Shared02.fact80 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
private theorem fact514 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact515 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact516 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1098 : (CompactSpace Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2
      let : CompactSpace Unit := h1
      let : TopologyByExample.EmbeddableInRealLine Unit := h2
      exact («conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h1097 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic30 (CompactSpace Unit) (TopologyByExample.EmbeddableInRealLine Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared02.fact81 Shared02.fact80 h1098
    exact h1097
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact32, fact36, fact38, fact39, fact45, fact46, fact49, fact55, fact54, fact57, fact62, fact65, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_true fact45) (dec_false fact46) (dec_false fact49) (dec_false fact55) (dec_false fact54) (dec_false fact57) (dec_true fact62) (dec_true fact65) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact76, fact78⟩, realises5⟩
-- 0000000000000000010100000000000: sum(metric-fan, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) := ⟨fact79, fact80, fact81, fact82, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact84, fact100, fact101, fact102, fact104, fact106, fact112, fact113, fact115, fact116, fact118, fact119, fact121, fact125, fact124, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) = (fun i ↦ (655360 : Nat).testBit i.val) :=
  Core.mk_realises 655360 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact84) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_false fact112) (dec_true fact113) (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_false fact121) (dec_false fact125) (dec_false fact124) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact138, fact140⟩, realises19⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact141, fact142, fact143, fact144, fact153, fact155, fact157, fact159, fact161, fact164, fact165, fact167, fact152, fact168, fact169, fact170, fact172, fact175, fact176, fact177, fact178, fact179, fact182, fact183, fact184, fact188, fact187, fact192, fact194, fact198, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact164) (dec_false fact165) (dec_false fact167) (dec_false fact152) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact172) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact188) (dec_false fact187) (dec_true fact192) (dec_true fact194) (dec_true fact198) (dec_true fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact207, fact210⟩, realises23⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact211, fact212, fact213, fact214, fact217, fact216, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact240, fact239, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact217) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact240) (dec_false fact239) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_true fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact245, fact246⟩, realises57⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact247, fact248, fact250, fact251, fact261, fact260, fact263, fact265, fact269, fact270, fact271, fact273, fact276, fact277, fact278, fact280, fact290, fact293, fact296, fact299, fact301, fact302, fact306, fact307, fact309, fact312, fact311, fact315, fact318, fact320, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_false fact251) (dec_false fact261) (dec_false fact260) (dec_false fact263) (dec_false fact265) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_true fact290) (dec_true fact293) (dec_false fact296) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_false fact312) (dec_false fact311) (dec_true fact315) (dec_true fact318) (dec_true fact320) (dec_true fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact328, fact329⟩, realises58⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨fact330, fact331, fact332, fact333, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact334, fact343, fact344, fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact358, fact357, fact359, fact360, fact361, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact334) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact358) (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact363, fact364⟩, realises107⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact365, fact366, fact367, fact368, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact369, fact378, fact379, fact380, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact369) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact398, fact399⟩, realises130⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact400, fact401, fact403, fact404, fact407, fact406, fact408, fact409, fact410, fact412, fact416, fact417, fact418, fact419, fact420, fact421, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact435, fact434, fact436, fact437, fact438, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact400) (dec_false fact401) (dec_true fact403) (dec_false fact404) (dec_false fact407) (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact412) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact424) (dec_true fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact435) (dec_false fact434) (dec_true fact436) (dec_true fact437) (dec_true fact438) (dec_true fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact440, fact441⟩, realises139⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact442, fact443, fact444, fact445, fact448, fact447, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact448) (dec_false fact447) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_true fact461) (dec_true fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact476, fact477⟩, realises147⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨fact478, fact479, fact37, fact480, fact481, fact8, fact10, fact12, fact14, fact482, fact483, fact20, fact5, fact484, fact485, fact486, fact487, fact488, fact31, fact33, fact489, fact491, fact40, fact490, fact492, fact493, fact53, fact56, fact58, fact63, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true fact478) (dec_true fact479) (dec_true fact37) (dec_false fact480) (dec_false fact481) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact482) (dec_false fact483) (dec_false fact20) (dec_false fact5) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_true fact488) (dec_false fact31) (dec_false fact33) (dec_true fact489) (dec_true fact491) (dec_true fact40) (dec_true fact490) (dec_false fact492) (dec_false fact493) (dec_false fact53) (dec_false fact56) (dec_true fact58) (dec_true fact63) (dec_true fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨fact75, fact77⟩, realises177⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨fact297, fact256, fact402, fact494, fact495, fact259, fact262, fact264, fact268, fact411, fact415, fact272, fact275, fact255, fact257, fact279, fact287, fact292, fact497, fact298, fact499, fact500, fact305, fact502, fact304, fact503, fact267, fact314, fact317, fact319, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true fact297) (dec_true fact256) (dec_true fact402) (dec_false fact494) (dec_false fact495) (dec_false fact259) (dec_false fact262) (dec_false fact264) (dec_false fact268) (dec_false fact411) (dec_false fact415) (dec_false fact272) (dec_true fact275) (dec_true fact255) (dec_false fact257) (dec_false fact279) (dec_true fact287) (dec_true fact292) (dec_false fact497) (dec_false fact298) (dec_false fact499) (dec_false fact500) (dec_false fact305) (dec_false fact502) (dec_true fact304) (dec_false fact503) (dec_false fact267) (dec_true fact314) (dec_true fact317) (dec_true fact319) (dec_true fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact282, fact303⟩, realises185⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact504, fact506, Shared02.fact95, fact507, fact508, Shared02.fact104, Shared02.fact106, fact512, fact509, fact510, Shared02.fact83, Shared02.fact99, Shared02.fact93, fact505, Shared02.fact79, Shared02.fact81, fact513, Shared02.fact103, Shared02.fact97, Shared02.fact94, fact516, fact515, Shared02.fact88, fact514, Shared02.fact98, fact517, Shared02.fact80, Shared02.fact90, Shared02.fact92, Shared02.fact89, Shared02.fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact504) (dec_true fact506) (dec_true Shared02.fact95) (dec_true fact507) (dec_true fact508) (dec_true Shared02.fact104) (dec_true Shared02.fact106) (dec_true fact512) (dec_true fact509) (dec_true fact510) (dec_true Shared02.fact83) (dec_true Shared02.fact99) (dec_true Shared02.fact93) (dec_true fact505) (dec_true Shared02.fact79) (dec_true Shared02.fact81) (dec_true fact513) (dec_true Shared02.fact103) (dec_false Shared02.fact97) (dec_true Shared02.fact94) (dec_true fact516) (dec_true fact515) (dec_true Shared02.fact88) (dec_true fact514) (dec_true Shared02.fact98) (dec_true fact517) (dec_true Shared02.fact80) (dec_true Shared02.fact90) (dec_true Shared02.fact92) (dec_true Shared02.fact89) (dec_true Shared02.fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared02.fact84, Shared02.fact102⟩, realises190⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
