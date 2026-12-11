/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
Generated witness proof shard 00 for explicit study spaces.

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
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic3 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact6 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic39 _ _ Shared02.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact7 : ¬(Countable (ℕ → ℕ)) :=
  propLogic12 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic27 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℕ → ℕ)))
private theorem fact9 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact10 : T0Space (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact22 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact11 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic41 _ _ Shared02.fact7 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic42 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact13 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact14 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic43 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic13 _ _ _ fact13 fact18 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic8 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic40 _ _ fact20 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact22 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact21 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact23 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact26 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact24 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic44 _ _ _ _ Shared02.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (ℕ → ℕ) := by
  have h42 : Nonempty (ℕ → ℕ) := inferInstance
  exact h42
private theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h43 : Nonempty (ℕ → ℕ) := condition25
  propLogic45 _ _ _ _ _ fact21 fact22 fact23 fact24 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact27 : T1Space (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact24 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact28 : T2Space (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact23 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact29 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic46 _ _ Shared02.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact30 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic46 _ _ Shared02.fact8 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact31 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic40 _ _ Shared02.fact16 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact32 : ¬(Finite (ℕ → ℕ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact33 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ Shared02.fact34 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
private theorem fact34 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic40 _ _ fact33 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic8 _ _ Shared02.fact34 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic40 _ _ fact35 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact37 : SecondCountableTopology (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact47 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact38 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic41 _ _ Shared02.fact36 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic47 _ _ _ _ _ fact34 fact36 fact37 fact38 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
private theorem fact42 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared02.fact42 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact43 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact44 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic11 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
private theorem fact45 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
private theorem fact46 : T0Space (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact48 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact47 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic42 _ _ _ _ fact45 fact46 fact38 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact48 : CompactSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact33 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact49 : T2Space (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact49 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact50 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic22 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact51 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact52 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact53 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact54 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic43 _ _ _ _ fact45 fact46 fact38 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic8 _ _ fact42 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact56 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic8 _ _ fact45 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact57 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact58 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic13 _ _ _ fact51 fact57 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℕ → Bool)))
private theorem fact59 : T1Space (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact50 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic11 _ _ _ fact42 fact38 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition61 : Nonempty (ℕ → Bool) := by
  have h104 : Nonempty (ℕ → Bool) := inferInstance
  exact h104
private theorem fact62 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h105 : Nonempty (ℕ → Bool) := condition61
  propLogic48 _ _ _ _ _ _ fact48 fact34 fact37 fact59 fact60 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact63 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic46 _ _ Shared02.fact37 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact64 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared02.fact43 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact65 : ¬(Finite (ℕ → Bool)) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact66 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨fact1, fact3, fact8, fact12, fact2, fact0, fact4, fact14, fact15, fact16, fact5, fact17, fact19, fact9, fact26, fact13, fact27, fact28, fact29, fact30, fact31, fact11, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false fact1) (dec_false fact3) (dec_false fact8) (dec_false fact12) (dec_false fact2) (dec_false fact0) (dec_true fact4) (dec_true fact14) (dec_true fact15) (dec_false fact16) (dec_true fact5) (dec_true fact17) (dec_false fact19) (dec_true fact9) (dec_true fact26) (dec_true fact13) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_false fact11) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact10, realises5⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨fact39, fact41, fact44, fact47, fact40, fact50, fact42, fact52, fact53, fact54, fact55, fact56, fact58, fact45, fact62, fact51, fact59, fact49, fact48, fact63, fact64, fact38, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false fact39) (dec_false fact41) (dec_false fact44) (dec_false fact47) (dec_false fact40) (dec_true fact50) (dec_true fact42) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_false fact58) (dec_true fact45) (dec_true fact62) (dec_true fact51) (dec_true fact59) (dec_true fact49) (dec_true fact48) (dec_false fact63) (dec_true fact64) (dec_false fact38) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, fact46, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared01.fact28, Shared01.fact21, Shared01.fact19, Shared01.fact3, Shared01.fact2, Shared01.fact8, Shared01.fact25, Shared01.fact1, fact66, Shared01.fact32, Shared01.fact18, Shared01.fact27, Shared01.fact24, Shared01.fact26, Shared01.fact14, Shared01.fact0, Shared01.fact31, Shared01.fact7, Shared01.fact5, Shared01.fact10, Shared01.fact6, Shared01.fact13, Shared01.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared01.fact28) (dec_false Shared01.fact21) (dec_false Shared01.fact19) (dec_false Shared01.fact3) (dec_false Shared01.fact2) (dec_true Shared01.fact8) (dec_true Shared01.fact25) (dec_true Shared01.fact1) (dec_true fact66) (dec_false Shared01.fact32) (dec_true Shared01.fact18) (dec_true Shared01.fact27) (dec_false Shared01.fact24) (dec_true Shared01.fact26) (dec_true Shared01.fact14) (dec_true Shared01.fact0) (dec_true Shared01.fact31) (dec_true Shared01.fact7) (dec_true Shared01.fact5) (dec_true Shared01.fact10) (dec_true Shared01.fact6) (dec_false Shared01.fact13) (dec_false Shared01.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared01.fact30, realises29⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
