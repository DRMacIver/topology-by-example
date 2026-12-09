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
public import TopologyByExample.Spaces.HilbertCube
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp1 := ((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3 := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (Bool) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp5 := (Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp7 := (ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp8 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))
private noncomputable abbrev sp9 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))
private noncomputable abbrev sp10 := (Bool) ⊕ (ℕ → unitInterval)
private theorem fact0 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact11 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact1 : ¬(PreconnectedSpace (sp3)) :=
  have _h4 : Nonempty (ℕ → ℕ) := inferInstance
  have _h5 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact0 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact12 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h10 : Nonempty (ℕ → ℕ) := inferInstance
  have _h11 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact2 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic63 _ _ _ Shared01.fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h16 : Nonempty (ℕ → ℕ) := inferInstance
  have _h17 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact4 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact7 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
private theorem fact9 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact10 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact11 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic111 _ _ _ fact7 fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact12 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact13 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
private theorem fact14 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
private theorem fact15 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic30 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic12 _ _ _ fact15 fact9 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h34 : Nonempty (ℕ → ℕ) := inferInstance
  have _h35 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact16 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact18 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
private theorem fact19 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact20 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h40 : Nonempty (ℕ → ℕ) := inferInstance
  have _h41 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact19 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact19 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact22 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h46 : Nonempty (ℕ → ℕ) := inferInstance
  have _h47 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact21 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact23 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
private theorem fact24 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
private theorem fact25 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
private theorem fact27 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic25 _ _ _ _ fact23 fact25 fact26 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h54 : Nonempty (ℕ → ℕ) := inferInstance
  have _h55 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact27 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h60 : Nonempty (ℕ → ℕ) := inferInstance
  have _h61 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact29 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact31 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic56 _ _ Shared01.fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact32 : ¬(DiscreteTopology (sp3)) :=
  have _h66 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic96 _ _ fact31 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
private theorem fact34 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic18 _ _ _ _ fact33 fact24 fact19 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h71 : Nonempty (ℕ → ℕ) := inferInstance
  have _h72 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact34 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact6 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact37 : BaireSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact38 : T1Space (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact42 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact39 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic69 _ _ _ _ Shared01.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact40 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic70 _ _ fact39 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact41 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h85 : Nonempty (ℕ → ℕ) := inferInstance
  have _h86 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ _ _ fact37 fact38 fact40 fact19 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact42 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
private theorem fact43 : ¬(ContractibleSpace (sp3)) :=
  propLogic51 _ _ _ fact42 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact44 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic81 _ _ _ _ Shared01.fact21 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact45 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic60 _ _ _ fact44 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact46 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic67 _ _ Shared01.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact47 : ¬(CompactSpace (sp3)) :=
  have _h99 : Nonempty (ℕ → ℕ) := inferInstance
  have _h100 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact46 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact48 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact49 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  have _h106 : Nonempty (ℕ → ℕ) := inferInstance
  have _h107 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact48 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact51 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic68 _ _ Shared01.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact52 : ¬(SigmaCompactSpace (sp3)) :=
  have _h113 : Nonempty (ℕ → ℕ) := inferInstance
  have _h114 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ fact51 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic142 _ _ _ fact39 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact54 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic51 _ _ _ fact40 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact55 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact35 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact56 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
private theorem fact57 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h125 : Nonempty (ℕ → ℕ) := inferInstance
  have _h126 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ _ fact55 fact57 fact58 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact61 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic53 _ _ Shared01.fact14 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h133 : Nonempty (ℕ → ℕ) := inferInstance
  have _h134 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ fact55 fact61 fact57 fact23 fact58 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h141 : Nonempty (ℕ → ℕ) := inferInstance
  have _h142 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ _ _ fact64 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h146 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * - 
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h145 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact23 fact26 h146
  exact h145
private theorem fact67 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h147 : Nonempty (ℕ → ℕ) := inferInstance
  have _h148 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic126 _ _ _ _ _ fact33 fact66 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h151 : Nonempty (ℕ → ℕ) := inferInstance
  have _h152 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic42 _ _ _ _ fact23 fact72 fact73 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact75 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic43 _ _ _ _ fact23 fact70 fact74 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h169 : Nonempty (ℕ → ℕ) := inferInstance
  have _h170 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact76 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h173 : Nonempty (ℕ → ℕ) := inferInstance
  have _h174 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact75 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h177 : Nonempty (ℕ → ℕ) := inferInstance
  have _h178 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact74 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact80 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h181 : Nonempty (ℕ → ℕ) := inferInstance
  have _h182 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact73 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic31 _ _ _ fact36 fact13 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic31 _ _ _ fact61 fact82 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h192 : Nonempty (ℕ → Bool) := inferInstance
  have h194 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h194
  have _h193 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h194
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact85 : ¬(PreconnectedSpace (sp0)) :=
  have h197 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h197
  have _h196 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h198 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ fact84 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h202 : Nonempty (ℕ → Bool) := inferInstance
  have h204 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h204
  have _h203 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h204
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact87 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h207 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h207
  have _h206 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h208 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ fact86 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact89 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic51 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact90 : ¬(LocallyConnectedSpace (sp0)) :=
  have h216 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h216
  have _h215 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h217 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ fact89 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact92 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic51 _ _ _ fact91 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact93 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact92 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact94 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic95 _ _ _ fact93 fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact94 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h231 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h231
  have _h230 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h232 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact16 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h236 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h236
  have _h235 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h237 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact19 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TotallySeparatedSpace (sp0)) :=
  have h241 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h241
  have _h240 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h242 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact21 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h246 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h246
  have _h245 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h247 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact27 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic19 _ _ _ fact25 fact19 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h253 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h253
  have _h252 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h254 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact100 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(DiscreteTopology (sp0)) :=
  have _h257 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic96 _ _ fact92 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h261 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h261
  have _h260 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h262 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact34 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact105 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact104 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact106 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : RegularSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact109 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact108 Shared01.fact37 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact110 : RegularSpace (sp0) :=
  propLogic1 _ _ _ fact109 fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : T1Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact112 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact111 Shared01.fact42 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact113 : T1Space (sp0) :=
  propLogic1 _ _ _ fact112 fact25 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h287 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h287
  have _h286 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h288 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact76 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic46 _ _ _ _ _ fact107 fact110 fact113 fact114 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact116 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact117 : ¬(ContractibleSpace (sp0)) :=
  propLogic66 _ _ _ fact116 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact119 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic97 _ _ _ fact118 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared01.fact5 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact121 : ¬(CompactSpace (sp0)) :=
  have h303 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h303
  have _h302 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h304 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ fact120 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic55 _ _ Shared02.fact40 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact123 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact122 Shared01.fact45 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact124 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact109 fact123 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact125 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic1 _ _ _ fact70 fact125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : T2Space (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact129 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact37 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact130 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact131 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic89 _ _ _ _ _ fact128 fact130 fact104 fact131 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic51 _ _ _ fact132 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact134 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact135 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic16 _ _ _ _ _ fact24 fact134 fact106 fact135 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic71 _ _ _ fact133 fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic15 _ _ _ _ fact57 fact25 fact10 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic64 _ _ _ fact138 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact140 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact64 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact141 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact140 Shared01.fact35 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact142 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h344 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h344
  have _h343 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h345 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ fact141 fact57 fact58 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact144 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact145 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact144 Shared01.fact14 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h355 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h355
  have _h354 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h356 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ _ fact141 fact145 fact57 fact23 fact58 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_rigidSpace
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h362 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h362
  have _h361 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h363 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact148 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact150 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h367 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h367
  have _h366 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h368 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ fact33 fact66 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h372 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h372
  have _h371 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h373 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h377 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h377
  have _h376 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h378 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact75 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h382 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h382
  have _h381 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h383 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact74 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h387 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h387
  have _h386 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h388 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact73 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact155 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact129 Shared01.fact6 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact156 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact155 fact13 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact145 fact82 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : ¬(PreconnectedSpace (sp1)) :=
  have h398 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h398
  have _h397 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h399 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact159 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h403 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h403
  have _h402 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h404 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic66 _ _ _ fact89 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact161 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact162 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic64 _ _ _ fact18 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact163 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact162 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact16 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact165 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic64 _ _ _ fact19 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact166 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic64 _ _ _ fact21 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact27 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact168 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact169 : ¬(DiscreteTopology (sp1)) :=
  propLogic64 _ _ _ fact9 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact170 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic64 _ _ _ fact34 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact171 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact172 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact158 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact173 : ¬(CompactSpace (sp1)) :=
  propLogic66 _ _ _ fact120 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact174 : RegularSpace (sp1) :=
  propLogic65 _ _ _ fact109 fact70 («conditional_rule.sum-regular» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact175 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic65 _ _ _ fact123 fact125 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact176 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact174 fact175 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact177 : SigmaCompactSpace (sp1) :=
  propLogic65 _ _ _ fact105 fact106 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact178 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic64 _ _ _ fact136 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact179 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic92 _ _ _ Shared01.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact180 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic137 _ _ _ fact179 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h450 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h450
  have _h449 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h451 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic183 _ _ _ _ _ _ _ _ _ _ _ fact141 fact57 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact183 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h457 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h457
  have _h456 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h458 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ fact145 fact82 fact141 fact57 fact8 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact184 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic74 _ _ _ fact148 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact186 : SecondCountableTopology (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact187 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic54 _ _ _ fact186 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact188 : SecondCountableTopology (sp1) :=
  propLogic65 _ _ _ fact187 fact23 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact189 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic64 _ _ _ fact26 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h473 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h464 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact188 fact189 h473
  exact h464
private theorem fact191 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic64 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact192 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact193 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact194 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic64 _ _ _ fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact195 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic65 _ _ _ fact155 fact13 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact196 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic65 _ _ _ fact145 fact82 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact197 : ¬(PreconnectedSpace (sp9)) :=
  have _h487 : Nonempty (ℕ → unitInterval) := inferInstance
  have h489 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h489
  have _h488 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact198 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h492 : Nonempty (ℕ → unitInterval) := inferInstance
  have h494 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h494
  have _h493 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact199 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic131 _ _ _ fact89 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact200 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact201 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact202 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic129 _ _ _ fact201 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact203 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic8 _ _ fact202 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact204 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic129 _ _ _ fact204 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact206 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact207 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic129 _ _ _ fact206 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact208 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact209 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic129 _ _ _ fact208 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact210 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic67 _ _ Shared01.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic129 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact212 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic129 _ _ _ fact212 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact214 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic56 _ _ Shared01.fact171 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact215 : ¬(DiscreteTopology (sp9)) :=
  propLogic129 _ _ _ fact214 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact216 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact217 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic129 _ _ _ fact216 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact218 : ¬(ContractibleSpace (sp9)) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact219 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic8 _ _ fact197 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact220 : ¬(CompactSpace (sp9)) :=
  propLogic131 _ _ _ fact120 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact221 : RegularSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact153 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact222 : RegularSpace (sp9) :=
  propLogic128 _ _ _ fact221 fact109 («conditional_rule.sum-regular» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact223 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic55 _ _ Shared01.fact150 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact224 : WeaklyLocallyCompactSpace (sp9) :=
  propLogic128 _ _ _ fact223 fact123 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact225 : LocallyCompactSpace (sp9) :=
  propLogic1 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp9)))
private theorem fact226 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic55 _ _ Shared01.fact150 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact227 : SigmaCompactSpace (sp9) :=
  propLogic128 _ _ _ fact226 fact105 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact228 : T2Space (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact169 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact229 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact156 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact230 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact231 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact232 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact228 fact230 fact226 fact231 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact233 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic129 _ _ _ fact232 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact234 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic132 _ _ _ fact179 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact235 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic194 _ _ _ Shared01.fact175 Shared01.fact160 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h567 : Nonempty (ℕ → unitInterval) := inferInstance
  have h569 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h569
  have _h568 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic195 _ _ _ fact235 fact89 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact238 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact239 : CompactSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact40 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact240 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ Shared02.fact78 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact241 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact241 fact91 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact243 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h584 : Nonempty (ℕ → Bool) := inferInstance
  propLogic91 _ _ _ _ _ _ fact239 fact240 fact186 fact111 fact242 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact244 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic31 _ _ _ fact243 Shared01.fact16 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact245 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic28 _ _ _ fact238 fact244 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact247 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact248 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic148 _ _ _ fact247 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact249 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact183 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact250 : SecondCountableTopology (sp9) :=
  propLogic128 _ _ _ fact249 fact187 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact251 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact252 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic129 _ _ _ fact251 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h599 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h592 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact250 fact252 h599
  exact h592
private theorem fact254 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact152 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact255 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact256 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact257 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact258 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic42 _ _ _ _ fact249 fact256 fact257 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact259 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic43 _ _ _ _ fact249 fact221 fact258 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact260 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact261 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic129 _ _ _ fact260 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact262 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic129 _ _ _ fact259 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact263 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic129 _ _ _ fact258 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact264 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic129 _ _ _ fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic128 _ _ _ fact229 fact155 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact266 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact184 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact267 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic128 _ _ _ fact266 fact145 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact268 : ¬(PreconnectedSpace (sp2)) :=
  have _h627 : Nonempty (ℕ → Bool) := inferInstance
  have _h628 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h631 : Nonempty (ℕ → Bool) := inferInstance
  have _h632 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic51 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact272 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic52 _ _ _ fact18 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact272 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact275 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic52 _ _ _ fact19 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic52 _ _ _ fact21 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact27 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact278 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic56 _ _ Shared02.fact44 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact279 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic51 _ _ _ fact278 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact280 : ¬(DiscreteTopology (sp2)) :=
  propLogic51 _ _ _ fact91 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact281 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic52 _ _ _ fact34 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact282 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact269 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact283 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact268 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact284 : CompactSpace (sp2) :=
  propLogic54 _ _ _ fact239 fact33 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact285 : RegularSpace (sp2) :=
  propLogic54 _ _ _ fact108 fact70 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact286 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic54 _ _ _ fact122 fact125 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact287 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact288 : SigmaCompactSpace (sp2) :=
  propLogic54 _ _ _ fact104 fact106 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact289 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic51 _ _ _ fact132 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact290 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic57 _ _ _ fact242 fact138 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h677 : Nonempty (ℕ → Bool) := inferInstance
  have _h678 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ fact140 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h683 : Nonempty (ℕ → Bool) := inferInstance
  have _h684 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ fact144 fact82 fact140 fact57 fact8 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic87 _ _ _ _ _ fact240 fact129 fact186 fact91 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic60 _ _ _ fact295 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact297 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic217 _ _ _ _ _ fact239 fact33 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact298 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic52 _ _ _ fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact299 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic52 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact300 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact301 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact302 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic52 _ _ _ fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic54 _ _ _ fact129 fact13 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact304 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic54 _ _ _ fact144 fact82 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact305 : ¬(PreconnectedSpace (sp8)) :=
  have _h709 : Nonempty (ℕ → unitInterval) := inferInstance
  have h711 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h711
  have _h710 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h714 : Nonempty (ℕ → unitInterval) := inferInstance
  have h716 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h716
  have _h715 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact307 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact88 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact308 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic131 _ _ _ fact307 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact309 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic7 _ _ fact305 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic129 _ _ _ fact201 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic8 _ _ fact310 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact312 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic129 _ _ _ fact204 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact313 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic129 _ _ _ fact206 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact314 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic129 _ _ _ fact208 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic129 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic129 _ _ _ fact212 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact317 : ¬(DiscreteTopology (sp8)) :=
  propLogic129 _ _ _ fact214 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact318 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic129 _ _ _ fact216 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact319 : ¬(ContractibleSpace (sp8)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact320 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic8 _ _ fact305 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact321 : CompactSpace (ℕ → unitInterval) :=
  propLogic53 _ _ Shared01.fact150 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact322 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact239 Shared02.fact40 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact323 : CompactSpace (sp8) :=
  propLogic128 _ _ _ fact321 fact322 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact324 : RegularSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact108 Shared02.fact66 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact325 : RegularSpace (sp8) :=
  propLogic128 _ _ _ fact221 fact324 («conditional_rule.sum-regular» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact326 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact122 Shared02.fact77 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact327 : WeaklyLocallyCompactSpace (sp8) :=
  propLogic128 _ _ _ fact223 fact326 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact328 : LocallyCompactSpace (sp8) :=
  propLogic1 _ _ _ fact325 fact327 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp8)))
private theorem fact329 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact104 Shared02.fact70 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact330 : SigmaCompactSpace (sp8) :=
  propLogic128 _ _ _ fact226 fact329 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact331 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic129 _ _ _ fact232 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact332 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic92 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact333 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic132 _ _ _ fact332 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact334 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h773 : Nonempty (ℕ → unitInterval) := inferInstance
  have h775 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h775
  have _h774 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic195 _ _ _ fact235 fact307 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact335 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact334 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact336 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic31 _ _ _ fact243 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact337 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic28 _ _ _ fact238 fact336 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic7 _ _ fact335 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact339 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic148 _ _ _ fact247 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact340 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact341 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ fact321 fact322 fact340 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact342 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic129 _ _ _ fact251 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact343 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic129 _ _ _ fact260 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact344 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic129 _ _ _ fact259 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact345 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic129 _ _ _ fact258 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact346 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic129 _ _ _ fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact129 Shared02.fact37 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic128 _ _ _ fact229 fact347 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact349 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic54 _ _ _ fact144 Shared02.fact69 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact350 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic128 _ _ _ fact266 fact349 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact351 : ¬(PreconnectedSpace (sp6)) :=
  have h809 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h809
  have _h808 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h809
    exact (inferInstance))
  have _h810 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ Shared01.fact11 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h814 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h814
  have _h813 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h814
    exact (inferInstance))
  have _h815 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ Shared01.fact12 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact353 : LocallyConnectedSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact29 fact14 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact354 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic111 _ _ _ Shared01.fact10 fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact355 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h825 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h825
  have _h824 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h825
    exact (inferInstance))
  have _h826 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact16 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact357 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h830 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h830
  have _h829 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h830
    exact (inferInstance))
  have _h831 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact19 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact358 : ¬(TotallySeparatedSpace (sp6)) :=
  have h835 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h835
  have _h834 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h835
    exact (inferInstance))
  have _h836 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact21 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h840 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h840
  have _h839 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h840
    exact (inferInstance))
  have _h841 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact27 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact360 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h845 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h845
  have _h844 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h845
    exact (inferInstance))
  have _h846 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ _ fact100 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact361 : ¬(DiscreteTopology (sp6)) :=
  have h850 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h850
  have _h849 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h850
    exact (inferInstance))
  propLogic96 _ _ fact9 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact362 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have h854 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h854
  have _h853 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h854
    exact (inferInstance))
  have _h855 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact34 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact363 : SigmaCompactSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact40 fact106 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact364 : RegularSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact37 fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact365 : T1Space (sp6) :=
  propLogic31 _ _ _ Shared01.fact42 fact25 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact366 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have h866 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h866
  have _h865 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h866
    exact (inferInstance))
  have _h867 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact76 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact367 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic46 _ _ _ _ _ fact363 fact364 fact365 fact366 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact368 : ¬(ContractibleSpace (sp6)) :=
  propLogic51 _ _ _ Shared01.fact13 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact369 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic60 _ _ _ Shared01.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact370 : ¬(CompactSpace (sp6)) :=
  have h876 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h876
  have _h875 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h876
    exact (inferInstance))
  have _h877 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic51 _ _ _ Shared01.fact5 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact371 : LocallyCompactSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact30 fact126 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact372 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact31 fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact373 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic52 _ _ _ fact138 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h887 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h887
  have _h886 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h887
    exact (inferInstance))
  have _h888 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 fact57 fact58 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact375 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact376 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h894 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h894
  have _h893 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h894
    exact (inferInstance))
  have _h895 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 Shared01.fact14 fact57 fact23 fact58 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact377 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact378 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h901 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h901
  have _h900 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h901
    exact (inferInstance))
  have _h902 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact379 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have h906 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h906
  have _h905 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h906
    exact (inferInstance))
  have _h907 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic126 _ _ _ _ _ fact33 fact66 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact380 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h911 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h911
  have _h910 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h911
    exact (inferInstance))
  have _h912 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact381 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have h916 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h916
  have _h915 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h916
    exact (inferInstance))
  have _h917 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact75 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact382 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have h921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h921
  have _h920 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h921
    exact (inferInstance))
  have _h922 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact74 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact383 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have h926 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h926
  have _h925 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h926
    exact (inferInstance))
  have _h927 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic117 _ _ _ fact73 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact384 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact6 fact13 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact385 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact14 fact82 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact386 : ¬(PreconnectedSpace (sp7)) :=
  have h935 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h935
  have _h934 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h935
    exact (inferInstance))
  have _h936 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h940 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h940
  have _h939 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h940
    exact (inferInstance))
  have _h941 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact388 : LocallyConnectedSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact29 fact14 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact389 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact390 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic52 _ _ _ fact18 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact391 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact390 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact392 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ fact16 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact393 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic52 _ _ _ fact19 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact394 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic52 _ _ _ fact21 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact27 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact396 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic52 _ _ _ fact100 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact397 : ¬(DiscreteTopology (sp7)) :=
  propLogic52 _ _ _ fact9 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact398 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic52 _ _ _ fact34 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact399 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact400 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact386 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact401 : ¬(CompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact5 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact402 : RegularSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact37 fact70 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact403 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact45 fact125 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact404 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact402 fact403 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact405 : SigmaCompactSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact40 fact106 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact406 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic51 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact407 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic142 _ _ _ Shared01.fact24 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact408 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h985 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h985
  have _h984 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h985
    exact (inferInstance))
  have _h986 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact409 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact408 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact410 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h992 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h992
  have _h991 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h992
    exact (inferInstance))
  have _h993 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact82 Shared01.fact35 fact57 fact8 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact411 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact412 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic60 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact413 : SecondCountableTopology (sp7) :=
  propLogic54 _ _ _ Shared01.fact39 fact23 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact414 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic52 _ _ _ fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h1004 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h999 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact413 fact414 h1004
  exact h999
private theorem fact416 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic52 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact417 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact418 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact419 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic52 _ _ _ fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact420 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact6 fact13 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact421 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic54 _ _ _ Shared01.fact14 fact82 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact422 : ¬(PreconnectedSpace (sp4)) :=
  have h1019 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1019
  have _h1018 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1019
    exact (inferInstance))
  have _h1020 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ Shared02.fact45 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h1024 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1024
  have _h1023 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1024
    exact (inferInstance))
  have _h1025 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic66 _ _ _ Shared02.fact46 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact424 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact62 fact14 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact425 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic95 _ _ _ Shared02.fact44 fact10 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact426 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact425 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h1035 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1035
  have _h1034 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1035
    exact (inferInstance))
  have _h1036 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact16 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact428 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h1040 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1040
  have _h1039 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1040
    exact (inferInstance))
  have _h1041 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact19 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact429 : ¬(TotallySeparatedSpace (sp4)) :=
  have h1045 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1045
  have _h1044 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1045
    exact (inferInstance))
  have _h1046 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact21 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h1050 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1050
  have _h1049 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1050
    exact (inferInstance))
  have _h1051 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact27 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact431 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h1055 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1055
  have _h1054 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1055
    exact (inferInstance))
  have _h1056 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic64 _ _ _ fact100 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact432 : ¬(DiscreteTopology (sp4)) :=
  have h1060 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1060
  have _h1059 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1060
    exact (inferInstance))
  propLogic96 _ _ fact9 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact433 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h1064 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1064
  have _h1063 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1064
    exact (inferInstance))
  have _h1065 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact34 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact434 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact70 fact106 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact435 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact66 fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact436 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared02.fact73 fact25 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact437 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h1076 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1076
  have _h1075 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1076
    exact (inferInstance))
  have _h1077 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact76 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact438 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic46 _ _ _ _ _ fact434 fact435 fact436 fact437 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact439 : ¬(ContractibleSpace (sp4)) :=
  propLogic66 _ _ _ Shared02.fact47 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact440 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic97 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact441 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact40 fact33 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact442 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact61 fact126 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact443 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact63 fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact444 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic64 _ _ _ fact138 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact445 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h1094 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1094
  have _h1093 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1094
    exact (inferInstance))
  have _h1095 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact64 fact57 fact58 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact446 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact445 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact447 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have h1101 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1101
  have _h1100 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1101
    exact (inferInstance))
  have _h1102 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact64 Shared02.fact69 fact57 fact23 fact58 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact448 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact446 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact449 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h1108 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1108
  have _h1107 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1108
    exact (inferInstance))
  have _h1109 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic97 _ _ _ Shared02.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact450 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h1113 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1113
  have _h1112 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1113
    exact (inferInstance))
  have _h1114 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ fact33 fact66 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact451 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h1118 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1118
  have _h1117 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1118
    exact (inferInstance))
  have _h1119 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact452 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have h1123 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1123
  have _h1122 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1123
    exact (inferInstance))
  have _h1124 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact75 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact453 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have h1128 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1128
  have _h1127 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1128
    exact (inferInstance))
  have _h1129 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact74 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact454 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have h1133 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1133
  have _h1132 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1133
    exact (inferInstance))
  have _h1134 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic74 _ _ _ fact73 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact455 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact37 fact13 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact456 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact69 fact82 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact457 : ¬(PreconnectedSpace (sp5)) :=
  have h1142 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1142
  have _h1141 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1142
    exact (inferInstance))
  have _h1143 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact458 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h1147 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1147
  have _h1146 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1147
    exact (inferInstance))
  have _h1148 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact459 : LocallyConnectedSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact62 fact14 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact460 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact461 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic64 _ _ _ fact18 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact462 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact461 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact463 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic64 _ _ _ fact16 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact464 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic64 _ _ _ fact19 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact465 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic64 _ _ _ fact21 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact27 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact467 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic64 _ _ _ fact100 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact468 : ¬(DiscreteTopology (sp5)) :=
  propLogic64 _ _ _ fact9 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact469 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic64 _ _ _ fact34 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact470 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact471 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact457 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact472 : CompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact40 fact33 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact473 : RegularSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact66 fact70 («conditional_rule.sum-regular» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact474 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact77 fact125 («conditional_rule.sum-weakly-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact475 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact476 : SigmaCompactSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact70 fact106 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact477 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact478 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic137 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact479 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h1192 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1192
  have _h1191 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1192
    exact (inferInstance))
  have _h1193 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic183 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact64 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact480 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact479 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact481 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have h1199 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1199
  have _h1198 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1199
    exact (inferInstance))
  have _h1200 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact69 fact82 Shared02.fact64 fact57 fact8 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact482 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact480 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact483 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic97 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact484 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ Shared02.fact40 fact33 fact66 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact485 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic64 _ _ _ fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact486 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic64 _ _ _ fact76 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact487 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact75 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact488 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact74 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact489 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic64 _ _ _ fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact490 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact37 fact13 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact491 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic65 _ _ _ Shared02.fact69 fact82 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact492 : ¬(PreconnectedSpace (sp10)) :=
  have h1224 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1224
  have _h1223 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1224
    exact (inferInstance))
  have _h1225 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact493 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h1229 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1229
  have _h1228 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1229
    exact (inferInstance))
  have _h1230 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic50 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact494 : LocallyConnectedSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact62 fact235 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact495 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic7 _ _ fact492 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact496 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic64 _ _ _ fact201 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact497 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic8 _ _ fact496 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact498 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic64 _ _ _ fact204 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact499 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic64 _ _ _ fact206 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact500 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic64 _ _ _ fact208 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic64 _ _ _ fact210 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact502 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic64 _ _ _ fact212 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact503 : ¬(DiscreteTopology (sp10)) :=
  propLogic64 _ _ _ fact214 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact504 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic64 _ _ _ fact216 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact505 : ¬(ContractibleSpace (sp10)) :=
  propLogic7 _ _ fact493 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact506 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic8 _ _ fact492 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact507 : CompactSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact40 fact321 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact508 : RegularSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact66 fact221 («conditional_rule.sum-regular» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact509 : WeaklyLocallyCompactSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact77 fact223 («conditional_rule.sum-weakly-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact510 : LocallyCompactSpace (sp10) :=
  propLogic1 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp10)))
private theorem fact511 : SigmaCompactSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact70 fact226 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact512 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic66 _ _ _ Shared02.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact513 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic137 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact514 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h1274 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1274
  have _h1273 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1274
    exact (inferInstance))
  have _h1275 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic165 _ _ _ _ _ Shared02.fact64 fact206 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact515 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic7 _ _ fact514 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact516 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic1 _ _ _ Shared02.fact49 fact238 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact517 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic7 _ _ fact515 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact518 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic97 _ _ _ Shared02.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact519 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ Shared02.fact40 fact321 fact340 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact520 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic64 _ _ _ fact251 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact521 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic64 _ _ _ fact260 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact522 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic64 _ _ _ fact259 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact523 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic64 _ _ _ fact258 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact524 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic64 _ _ _ fact257 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact525 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact37 fact229 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact526 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic65 _ _ _ Shared02.fact69 fact266 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact527 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact528 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic181 _ _ _ _ fact13 fact82 fact18 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact529 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact530 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact531 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact530 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact1, fact3, fact5, fact11, fact12, fact17, fact20, fact22, fact28, fact30, fact32, fact35, fact41, fact43, fact45, fact47, fact50, fact52, fact53, fact54, fact59, fact60, fact62, fact63, fact65, fact67, fact68, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact11) (dec_false fact12) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact35) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact50) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact81, fact83⟩, realises13⟩
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact85, fact87, fact90, fact94, fact95, fact96, fact97, fact98, fact99, fact101, fact102, fact103, fact115, fact117, fact119, fact121, fact127, fact107, fact137, fact139, fact142, fact143, fact146, fact147, fact149, fact150, fact151, fact114, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact85) (dec_false fact87) (dec_false fact90) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_true fact127) (dec_true fact107) (dec_false fact137) (dec_false fact139) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact114) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact156, fact157⟩, realises24⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact158, fact159, fact160, fact161, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact162, fact171, fact172, fact173, fact176, fact177, fact178, fact180, fact181, fact182, fact183, fact184, fact185, fact190, fact189, fact191, fact192, fact193, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact162) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact190) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact195, fact196⟩, realises29⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨fact197, fact198, fact199, fact200, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact202, fact218, fact219, fact220, fact225, fact227, fact233, fact234, fact236, fact237, fact245, fact246, fact248, fact253, fact252, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact202) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact225) (dec_true fact227) (dec_false fact233) (dec_true fact234) (dec_false fact236) (dec_false fact237) (dec_true fact245) (dec_false fact246) (dec_false fact248) (dec_false fact253) (dec_false fact252) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact265, fact267⟩, realises34⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact268, fact269, fact270, fact271, fact273, fact274, fact275, fact276, fact277, fact279, fact280, fact281, fact272, fact282, fact283, fact284, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact272) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact303, fact304⟩, realises36⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact305, fact306, fact308, fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact310, fact319, fact320, fact323, fact328, fact330, fact331, fact333, fact334, fact335, fact337, fact338, fact339, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact305) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact310) (dec_false fact319) (dec_false fact320) (dec_true fact323) (dec_true fact328) (dec_true fact330) (dec_false fact331) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact348, fact350⟩, realises47⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact367, fact368, fact369, fact370, fact371, fact363, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact366, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_true fact363) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact366) (dec_false fact381) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact384, fact385⟩, realises115⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact386, fact387, fact388, fact389, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact390, fact399, fact400, fact401, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact415, fact414, fact416, fact417, fact418, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact390) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact404) (dec_true fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact415) (dec_false fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact420, fact421⟩, realises119⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact438, fact439, fact440, fact441, fact442, fact434, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact437, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_true fact442) (dec_true fact434) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact437) (dec_false fact452) (dec_false fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact455, fact456⟩, realises124⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact457, fact458, fact459, fact460, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact461, fact470, fact471, fact472, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact461) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_true fact475) (dec_true fact476) (dec_false fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact490, fact491⟩, realises127⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact492, fact493, fact494, fact495, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact496, fact505, fact506, fact507, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact496) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact510) (dec_true fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact525, fact526⟩, realises131⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨fact57, fact527, fact14, fact528, fact529, fact16, fact19, fact21, fact27, fact100, fact9, fact34, fact18, fact135, fact56, fact33, fact126, fact106, fact136, fact138, fact58, fact530, fact8, fact531, fact148, fact66, fact26, fact76, fact75, fact74, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true fact57) (dec_true fact527) (dec_true fact14) (dec_false fact528) (dec_false fact529) (dec_false fact16) (dec_false fact19) (dec_false fact21) (dec_false fact27) (dec_false fact100) (dec_false fact9) (dec_false fact34) (dec_false fact18) (dec_true fact135) (dec_true fact56) (dec_true fact33) (dec_true fact126) (dec_true fact106) (dec_false fact136) (dec_false fact138) (dec_false fact58) (dec_false fact530) (dec_false fact8) (dec_false fact531) (dec_false fact148) (dec_false fact66) (dec_false fact26) (dec_false fact76) (dec_false fact75) (dec_false fact74) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨fact13, fact82⟩, realises178⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
