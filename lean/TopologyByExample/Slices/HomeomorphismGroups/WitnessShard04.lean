/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
Generated witness proof shard 04 for explicit study spaces.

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
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ _ Shared02.fact56 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic26 _ _ _ Shared02.fact61 Shared02.fact64 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared02.fact63 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
private theorem fact10 : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ Shared02.fact61 fact10 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic75 _ _ _ _ _ _ fact8 fact11 Shared02.fact56 Shared02.fact65 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h25 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
private theorem fact18 : Finite TopologyByExample.FourPointCrown := inferInstance
private theorem fact19 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
private theorem fact20 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact22 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
private theorem fact23 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
private theorem fact24 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic26 _ _ _ fact18 fact23 (fun _ _ ↦ «conditional_rule.finite-t0-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
private theorem fact25 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic12 _ _ _ fact18 fact23 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
private theorem fact26 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
private theorem fact27 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact29 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic76 _ _ _ fact25 fact29 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact32 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic77 _ _ _ _ fact21 fact23 fact29 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact33 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact34 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact35 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
private theorem fact36 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ _ fact35 fact30 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact37 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
private theorem fact38 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic77 _ _ _ _ fact21 fact23 fact29 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact39 : Countable TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact40 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic78 _ _ _ fact39 fact29 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact41 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ _ fact23 fact27 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact42 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact43 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact44 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact45 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact46 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic0 _ _ Shared03.fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact47 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic1 _ _ Shared03.fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact48 : PreconnectedSpace Unit :=
  propLogic0 _ _ Shared03.fact31 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact49 : Finite Unit :=
  propLogic0 _ _ Shared03.fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared02.fact66, Shared02.fact59, Shared02.fact57, Shared02.fact52, Shared02.fact70, fact0, fact1, fact2, fact3, fact4, Shared02.fact60, fact5, fact6, fact7, fact12, fact13, Shared02.fact68, Shared02.fact67, Shared02.fact54, Shared02.fact56, Shared02.fact61, fact16, Shared02.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared02.fact66) (dec_false Shared02.fact59) (dec_false Shared02.fact57) (dec_false Shared02.fact52) (dec_false Shared02.fact70) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared02.fact60) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact12) (dec_false fact13) (dec_true Shared02.fact68) (dec_true Shared02.fact67) (dec_false Shared02.fact54) (dec_true Shared02.fact56) (dec_true Shared02.fact61) (dec_false fact16) (dec_false Shared02.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared02.fact69, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨fact17, fact19, fact20, fact21, fact22, fact24, fact30, fact31, fact32, fact33, fact34, fact36, fact37, fact38, fact40, fact41, fact26, fact27, fact42, fact35, fact28, fact29, fact18⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false fact17) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_true fact22) (dec_true fact24) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_false fact41) (dec_false fact26) (dec_false fact27) (dec_true fact42) (dec_true fact35) (dec_false fact28) (dec_false fact29) (dec_true fact18)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, fact23, realises45⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared03.fact29, Shared03.fact40, Shared03.fact38, Shared03.fact30, Shared03.fact51, Shared03.fact34, fact45, fact44, fact46, fact47, Shared03.fact41, Shared03.fact44, Shared03.fact42, Shared03.fact47, Shared03.fact37, fact43, Shared03.fact49, Shared03.fact48, Shared03.fact33, fact48, Shared03.fact43, Shared03.fact36, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact29) (dec_true Shared03.fact40) (dec_true Shared03.fact38) (dec_true Shared03.fact30) (dec_true Shared03.fact51) (dec_true Shared03.fact34) (dec_true fact45) (dec_true fact44) (dec_true fact46) (dec_true fact47) (dec_true Shared03.fact41) (dec_true Shared03.fact44) (dec_true Shared03.fact42) (dec_true Shared03.fact47) (dec_true Shared03.fact37) (dec_true fact43) (dec_true Shared03.fact49) (dec_true Shared03.fact48) (dec_true Shared03.fact33) (dec_true fact48) (dec_true Shared03.fact43) (dec_true Shared03.fact36) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared03.fact50, realises56⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
