/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.Rationals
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
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
Generated witness proof shard 06 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ fact1 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ fact4 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ fact3 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
private theorem fact8 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic7 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ fact10 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ fact9 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact13 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic93 _ _ fact0 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h22 : Nonempty ℚ := inferInstance
  propLogic80 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact18 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
private theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic94 _ _ fact19 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h37 : Nonempty ℚ := inferInstance
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact22 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h44 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
private theorem fact26 : T2Space ℚ :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
private theorem fact27 : T1Space ℚ :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
private theorem fact28 : T0Space ℚ :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
private theorem fact29 : T0Space (sp0) :=
  propLogic94 _ _ fact28 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact30 : ¬(T2Space (sp0)) :=
  have _h56 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact32 : ¬(T1Space (sp0)) :=
  have _h60 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact33 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
private theorem fact34 : ¬(CompactSpace ℚ) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact35 : ¬(CompactSpace (sp0)) :=
  propLogic93 _ _ fact34 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact36 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact37 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact38 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact39 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic93 _ _ fact33 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact40 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact41 : ¬(Finite ℚ) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℚ)))
private theorem fact42 : ¬(Finite (sp0)) :=
  propLogic93 _ _ fact41 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic93 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ fact4 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ fact10 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ fact9 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact48 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic93 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h93 : Nonempty ℚ := inferInstance
  propLogic80 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic94 _ _ fact19 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact54 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h104 : Nonempty ℚ := inferInstance
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact55 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact56 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact57 : Countable ℚ := inferInstance
private theorem fact58 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h113 : Nonempty ℚ := inferInstance
  propLogic84 _ _ fact58 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact60 : T0Space (sp1) :=
  propLogic94 _ _ fact28 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact61 : ¬(T2Space (sp1)) :=
  have _h119 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact62 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact63 : ¬(T1Space (sp1)) :=
  have _h123 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact64 : CompactSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact65 : PreconnectedSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h130 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact67 : ¬(DiscreteTopology (sp1)) :=
  have _h133 : Nonempty ℚ := inferInstance
  propLogic50 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact68 : ¬(Finite (sp1)) :=
  propLogic93 _ _ fact41 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact69 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact70 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact71 : ¬(DiscreteTopology ℚ) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact72 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic24 _ _ _ _ fact70 fact28 fact71 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℚ)))
private theorem fact73 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact74 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact75 : ¬(Subsingleton ℚ) :=
  have _h145 : Nonempty ℚ := inferInstance
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic9 _ _ _ fact7 fact75 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact77 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic78 _ _ _ fact57 fact71 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact78 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
private theorem fact79 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
private theorem fact80 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) :=
  propLogic5 _ _ _ fact79 fact75 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (ℚ)))
private theorem fact81 : ¬(PreconnectedSpace ℚ) :=
  propLogic4 _ _ _ fact57 fact80 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (ℚ)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact2, fact5, fact6, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact20, fact21, fact22, fact23, fact24, fact31, fact32, fact30, fact35, fact37, fact38, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact2) (dec_false fact5) (dec_false fact6) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_false fact31) (dec_false fact32) (dec_false fact30) (dec_false fact35) (dec_true fact37) (dec_false fact38) (dec_false fact40) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact29, realises0⟩
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact59, fact62, fact63, fact61, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact59) (dec_false fact62) (dec_false fact63) (dec_false fact61) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact60, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨fact1, fact4, fact3, fact10, fact9, fact0, fact18, fact8, fact69, fact72, fact19, fact73, fact76, fact70, fact77, fact7, fact27, fact26, fact34, fact81, fact25, fact71, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false fact1) (dec_false fact4) (dec_false fact3) (dec_false fact10) (dec_false fact9) (dec_false fact0) (dec_true fact18) (dec_true fact8) (dec_true fact69) (dec_false fact72) (dec_true fact19) (dec_true fact73) (dec_false fact76) (dec_true fact70) (dec_false fact77) (dec_true fact7) (dec_true fact27) (dec_true fact26) (dec_false fact34) (dec_false fact81) (dec_true fact25) (dec_false fact71) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, fact28, realises3⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
