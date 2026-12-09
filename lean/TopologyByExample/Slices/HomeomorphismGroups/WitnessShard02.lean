/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.CocountableTopology ℝ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact4 : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
private theorem fact5 : TopologyByExample.BihomogeneousSpace (sp0) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact6 : TopologyByExample.HomogeneousSpace (sp0) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have h12 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h12
  (by
    let X := ℝ
    let h_uncountable := h12
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact8 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic7 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp0)))
private theorem fact10 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := TopologyByExample.HomeoGroups.cocountableReal_slh
private theorem fact11 : T1Space (sp0) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact12 : T0Space (sp0) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp0)))
private theorem fact13 : ¬(DiscreteTopology (sp0)) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic28 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp0)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic22 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp0)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp0)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (sp0) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
private theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) := TopologyByExample.HomeoGroups.cocountableReal_cdh
private theorem fact20 : PreirreducibleSpace (sp0) :=
  have h31 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h31
  (by
    let X := ℝ
    let h_uncountable := h31
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
private theorem fact21 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  have h34 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h34
  (by
    let X := ℝ
    let h_uncountable := h34
    exact (TopologyByExample.CocountableTopology.not_biconnected))
private theorem fact22 : ¬(Subsingleton (sp0)) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp0)))
private theorem fact23 : ¬(T2Space (sp0)) :=
  propLogic19 _ _ _ fact20 fact22 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp0)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ _ fact12 fact23 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact25 : TopologyByExample.AnticompactSpace (sp0) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact26 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic19 _ _ _ fact25 fact8 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (sp0)))
private theorem fact27 : ¬(CompactSpace (sp0)) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp0)))
private theorem fact28 : TopologyByExample.StronglyConnectedSpace (sp0) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (sp0)))
private theorem fact29 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp0)))
private theorem fact30 : LindelofSpace (sp0) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ _ fact30 fact7 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp0)))
private theorem fact32 : ¬(SecondCountableTopology (sp0)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp0)))
private theorem fact33 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact37 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
private theorem fact38 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact39 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
private theorem fact40 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
private theorem fact41 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact42 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic28 _ _ _ _ fact37 fact39 fact41 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
private theorem fact45 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact46 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact47 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ _ _ fact37 fact39 fact41 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact49 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact50 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic20 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
private theorem fact53 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h78 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h78
  (by
    let X := ℕ
    let h_infinite := h78
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact39 fact53 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact55 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h81 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h81
  (by
    let X := ℕ
    let h_infinite := h81
    exact (inferInstance))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact57 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact58 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic3 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic19 _ _ _ Shared02.fact0 Shared02.fact1 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1, fact3, fact9, fact14, fact2, fact0, fact6, fact5, fact4, fact15, fact16, fact17, fact18, fact10, fact19, fact24, fact11, fact23, fact27, fact29, fact31, fact13, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false fact1) (dec_false fact3) (dec_false fact9) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact6) (dec_true fact5) (dec_true fact4) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact10) (dec_true fact19) (dec_false fact24) (dec_true fact11) (dec_false fact23) (dec_false fact27) (dec_true fact29) (dec_false fact31) (dec_false fact13) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact12, realises4⟩
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨fact36, fact35, fact34, fact42, fact43, fact44, fact47, fact46, fact45, fact48, fact51, fact49, fact52, fact37, fact40, fact54, fact38, fact53, fact50, fact55, fact56, fact41, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false fact36) (dec_false fact35) (dec_false fact34) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_true fact47) (dec_true fact46) (dec_true fact45) (dec_false fact48) (dec_true fact51) (dec_true fact49) (dec_false fact52) (dec_true fact37) (dec_false fact40) (dec_false fact54) (dec_true fact38) (dec_false fact53) (dec_true fact50) (dec_true fact55) (dec_false fact56) (dec_false fact41) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, fact39, realises24⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared02.fact19, Shared02.fact12, Shared02.fact11, Shared02.fact2, Shared02.fact25, Shared02.fact6, Shared02.fact13, Shared02.fact4, fact58, fact59, Shared02.fact14, Shared02.fact18, Shared02.fact15, Shared02.fact17, Shared02.fact10, Shared02.fact3, Shared02.fact24, Shared02.fact23, Shared02.fact5, Shared02.fact8, Shared02.fact16, Shared02.fact0, Shared02.fact1⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared02.fact19) (dec_false Shared02.fact12) (dec_false Shared02.fact11) (dec_false Shared02.fact2) (dec_false Shared02.fact25) (dec_true Shared02.fact6) (dec_true Shared02.fact13) (dec_true Shared02.fact4) (dec_true fact58) (dec_false fact59) (dec_true Shared02.fact14) (dec_true Shared02.fact18) (dec_false Shared02.fact15) (dec_true Shared02.fact17) (dec_true Shared02.fact10) (dec_true Shared02.fact3) (dec_true Shared02.fact24) (dec_true Shared02.fact23) (dec_false Shared02.fact5) (dec_false Shared02.fact8) (dec_true Shared02.fact16) (dec_true Shared02.fact0) (dec_false Shared02.fact1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact22, realises26⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
