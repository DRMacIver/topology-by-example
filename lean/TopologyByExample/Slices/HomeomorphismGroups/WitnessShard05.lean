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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary
private noncomputable abbrev sp1 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private noncomputable abbrev sp3 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic18 _ _ _ Shared02.fact71 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
private theorem fact9 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic81 _ _ _ Shared02.fact77 Shared02.fact84 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic91 _ _ _ _ _ Shared02.fact71 fact9 fact10 fact1 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h21 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h21
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty (Set.Ico (0 : ℝ) 1) := condition14
  propLogic11 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic20 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic72 _ _ _ Shared03.fact20 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition18 : Nontrivial TopologyByExample.FourPointCrown := by
  have h28 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nonempty Bool := by
  have h31 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h31
  have h30 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h31
    exact (inferInstance))
  exact h30
private theorem fact20 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h29 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h32 : Nonempty Bool := condition19
  propLogic116 _ _ _ _ _ Shared03.fact39 Shared03.fact28 Shared03.fact40 Shared03.fact11 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact21 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h35 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h36 : Nonempty Bool := condition19
  propLogic116 _ _ _ _ _ Shared03.fact39 Shared03.fact28 Shared03.fact41 Shared03.fact12 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact22 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h39 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h40 : Nonempty Bool := condition19
  propLogic117 _ _ _ _ _ Shared03.fact39 Shared03.fact28 Shared03.fact30 Shared03.fact0 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact23 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h43 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h44 : Nonempty Bool := condition19
  propLogic116 _ _ _ _ _ Shared03.fact39 Shared03.fact28 Shared03.fact51 Shared03.fact27 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact24 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h47 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h48 : Nonempty Bool := condition19
  propLogic117 _ _ _ _ _ Shared03.fact39 Shared03.fact28 Shared03.fact33 Shared03.fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact25 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h51 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h52 : Nonempty Bool := condition19
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared03.fact28 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact26 : T0Space (sp2) :=
  propLogic73 _ _ _ Shared03.fact34 Shared03.fact24 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact27 : ¬(T1Space (sp2)) :=
  propLogic76 _ _ _ Shared03.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic22 _ _ _ fact26 fact27 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty TopologyByExample.FourPointCrown := by
  have h62 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h62
private theorem fact30 : ¬(PreconnectedSpace (sp2)) :=
  have _h63 : Nonempty TopologyByExample.FourPointCrown := condition29
  have _h64 : Nonempty Bool := condition19
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact31 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact52 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact32 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic58 _ _ _ fact30 fact31 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact33 : ¬(DiscreteTopology (sp2)) :=
  propLogic76 _ _ _ Shared03.fact44 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact34 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic51 _ _ _ fact30 fact33 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact35 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic44 _ _ _ Shared03.fact45 Shared03.fact14 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact36 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact37 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic77 _ _ _ Shared03.fact46 Shared03.fact15 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact38 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact36 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic119 _ _ _ _ _ _ _ Shared03.fact50 Shared03.fact22 Shared03.fact49 Shared03.fact44 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact40 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact38 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact41 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact42 : ¬(T2Space (sp2)) :=
  propLogic76 _ _ _ Shared03.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact43 : CompactSpace (sp2) :=
  propLogic73 _ _ _ Shared03.fact32 Shared03.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact44 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact43 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact45 : Finite (sp2) :=
  propLogic73 _ _ _ Shared03.fact31 Shared03.fact3 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact46 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic64 _ _ _ Shared03.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty Unit := by
  have h99 : Nonempty Unit := inferInstance
  exact h99
private theorem fact48 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h98 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h100 : Nonempty Unit := condition47
  propLogic120 _ _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact40 Shared03.fact65 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact49 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h103 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h104 : Nonempty Unit := condition47
  propLogic120 _ _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact41 Shared03.fact62 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact50 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have _h107 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h108 : Nonempty Unit := condition47
  propLogic54 _ _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact30 Shared03.fact54 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact51 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h111 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h112 : Nonempty Unit := condition47
  propLogic120 _ _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact51 Shared03.fact77 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact52 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h115 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h116 : Nonempty Unit := condition47
  propLogic54 _ _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact33 Shared03.fact58 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact53 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h119 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h120 : Nonempty Unit := condition47
  propLogic55 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact39 Shared03.fact78 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact54 : T0Space (sp3) :=
  propLogic63 _ _ _ Shared03.fact34 Shared03.fact74 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact55 : ¬(T1Space (sp3)) :=
  propLogic57 _ _ _ Shared03.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact56 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic22 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h130 : Nonempty TopologyByExample.FourPointCrown := condition29
  have _h131 : Nonempty Unit := condition47
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact58 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic57 _ _ _ Shared03.fact52 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact59 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic58 _ _ _ fact57 fact58 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact60 : ¬(DiscreteTopology (sp3)) :=
  propLogic57 _ _ _ Shared03.fact44 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact61 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic51 _ _ _ fact57 fact60 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact62 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic81 _ _ _ Shared03.fact45 Shared03.fact66 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact63 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic57 _ _ _ Shared03.fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact64 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h145 : Nontrivial TopologyByExample.FourPointCrown := condition18
  have _h146 : Nonempty Unit := condition47
  propLogic61 _ _ _ _ Shared03.fact39 Shared03.fact78 Shared03.fact67 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact65 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact63 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic121 _ _ _ _ _ _ _ Shared03.fact50 Shared03.fact71 Shared03.fact49 Shared03.fact44 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact67 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic57 _ _ _ Shared03.fact38 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact69 : ¬(T2Space (sp3)) :=
  propLogic57 _ _ _ Shared03.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact70 : CompactSpace (sp3) :=
  propLogic63 _ _ _ Shared03.fact32 Shared03.fact57 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact71 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic57 _ _ _ Shared03.fact43 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact72 : Finite (sp3) :=
  propLogic63 _ _ _ Shared03.fact31 Shared03.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact73 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have h167 : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.cyclic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_nontorsion := h167
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h168 : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp1) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h165 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact73 h168
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h169 : (TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.RigidSpace (sp1) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (sp1))
  have h164 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic11 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.RigidSpace (sp1)) fact74 h169
  exact h164
private theorem fact76 : Countable (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
private theorem fact77 : TopologyByExample.UniquelyHomogeneousSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h173 : (Countable (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp1))
  have h170 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic16 (Countable (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact76 fact77 h173
  exact h170
private theorem fact79 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have h175 : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a := TopologyByExample.Spaces.Incidence.cyclic_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_abelian := h175
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact80 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.HomogeneousSpace (sp1) := by
  have h178 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h177 : TopologyByExample.HomogeneousSpace (sp1) := propLogic0 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact77 h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h180 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h179 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact79 fact73 h180
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h182 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact82 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h184 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h183 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact81 h184
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h186 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h185 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic1 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact81 h186
  exact h185
private theorem fact86 : ¬(Finite (sp1)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(Subsingleton (sp1)) := by
  have h190 : (Subsingleton (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp1))
  have h188 : ¬(Subsingleton (sp1)) := propLogic11 (Finite (sp1)) (Subsingleton (sp1)) fact86 h190
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h191 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic29 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact77 fact87 h191
  exact h187
private theorem fact89 : T1Space (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : T0Space (sp1) := by
  have h195 : (T1Space (sp1)) → (T0Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp1))
  have h193 : T0Space (sp1) := propLogic0 (T0Space (sp1)) (T1Space (sp1)) fact89 h195
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(DiscreteTopology (sp1)) := by
  have h197 : (DiscreteTopology (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : DiscreteTopology (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp1))
  have h196 : ¬(DiscreteTopology (sp1)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (Finite (sp1)) fact79 fact86 h197
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h198 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h192 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic109 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (T0Space (sp1)) fact79 fact90 fact91 h198
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h200 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h199 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic104 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact76 fact91 h200
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h202 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) fact82 h202
  exact h201
private theorem fact95 : TopologicalSpace.NoetherianSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : CompactSpace (sp1) := by
  have h206 : (TopologicalSpace.NoetherianSpace (sp1)) → (CompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp1) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp1))
  have h204 : CompactSpace (sp1) := propLogic0 (CompactSpace (sp1)) (TopologicalSpace.NoetherianSpace (sp1)) fact95 h206
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h208 : (TopologyByExample.ScatteredSpace (sp1)) → (T1Space (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp1) := h1
    let : T1Space (sp1) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp1))
  have h207 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic122 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (Finite (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T1Space (sp1)) fact89 fact79 fact86 h208
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(T2Space (sp1)) := by
  have h209 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h203 : ¬(T2Space (sp1)) := propLogic123 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact96 fact76 fact97 h209
  exact h203
private theorem fact99 : PreirreducibleSpace (sp1) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : TopologyByExample.StronglyConnectedSpace (sp1) := by
  have h213 : (PreirreducibleSpace (sp1)) → (TopologyByExample.StronglyConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : PreirreducibleSpace (sp1) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp1))
  have h211 : TopologyByExample.StronglyConnectedSpace (sp1) := propLogic1 (PreirreducibleSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact99 h213
  exact h211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : PreconnectedSpace (sp1) := by
  have h214 : (TopologyByExample.StronglyConnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp1) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h210 : PreconnectedSpace (sp1) := propLogic0 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyConnectedSpace (sp1)) fact100 h214
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h216 : (CompactSpace (sp1)) → (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h215 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic10 (CompactSpace (sp1)) (DiscreteTopology (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact96 fact77 fact91 h216
  exact h215
private theorem fact103 : TopologyByExample.UniquelyHomogeneousSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.HomogeneousSpace (sp0) := by
  have h220 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h218 : TopologyByExample.HomogeneousSpace (sp0) := propLogic0 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact103 h220
  exact h218
private theorem fact105 : ¬(Finite (sp0)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(Subsingleton (sp0)) := by
  have h223 : (Subsingleton (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp0))
  have h221 : ¬(Subsingleton (sp0)) := propLogic11 (Finite (sp0)) (Subsingleton (sp0)) fact105 h223
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h224 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.RigidSpace (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.RigidSpace (sp0) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h217 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic14 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.RigidSpace (sp0)) (Subsingleton (sp0)) fact104 fact106 h224
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h226 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp0) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp0))
  have h225 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic8 (Finite (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact104 fact105 h226
  exact h225
private theorem fact109 : Countable (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h229 : (Countable (sp0)) → (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp0))
  have h227 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic16 (Countable (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact109 fact103 h229
  exact h227
private theorem fact111 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have h231 : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a := TopologyByExample.Spaces.Incidence.ternary_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_abelian := h231
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact112 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have h233 : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.ternary_torsion
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_torsion := h233
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact113 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  have h236 : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x := TopologyByExample.Spaces.Incidence.ternary_nonbool
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_nonboolean := h236
    exact (TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h238 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h237 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic11 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact114 h238
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h240 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h239 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact104 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h242 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h241 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic1 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact104 h242
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h244 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h243 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic29 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact103 fact106 h244
  exact h243
private theorem fact119 : T1Space (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : T0Space (sp0) := by
  have h248 : (T1Space (sp0)) → (T0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp0))
  have h246 : T0Space (sp0) := propLogic0 (T0Space (sp0)) (T1Space (sp0)) fact119 h248
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(DiscreteTopology (sp0)) := by
  have h250 : (DiscreteTopology (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : DiscreteTopology (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp0))
  have h249 : ¬(DiscreteTopology (sp0)) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (Finite (sp0)) fact111 fact105 h250
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h251 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h245 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic109 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (T0Space (sp0)) fact111 fact120 fact121 h251
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h253 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h252 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic104 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact109 fact121 h253
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h255 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h254 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (TopologyByExample.BihomogeneousSpace (sp0)) fact114 h255
  exact h254
private theorem fact125 : TopologicalSpace.NoetherianSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : CompactSpace (sp0) := by
  have h259 : (TopologicalSpace.NoetherianSpace (sp0)) → (CompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp0) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp0))
  have h257 : CompactSpace (sp0) := propLogic0 (CompactSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) fact125 h259
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h261 : (TopologyByExample.ScatteredSpace (sp0)) → (T1Space (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp0) := h1
    let : T1Space (sp0) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp0))
  have h260 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic122 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (Finite (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T1Space (sp0)) fact119 fact111 fact105 h261
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(T2Space (sp0)) := by
  have h262 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h256 : ¬(T2Space (sp0)) := propLogic123 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact126 fact109 fact127 h262
  exact h256
private theorem fact129 : PreirreducibleSpace (sp0) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : TopologyByExample.StronglyConnectedSpace (sp0) := by
  have h266 : (PreirreducibleSpace (sp0)) → (TopologyByExample.StronglyConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : PreirreducibleSpace (sp0) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp0))
  have h264 : TopologyByExample.StronglyConnectedSpace (sp0) := propLogic1 (PreirreducibleSpace (sp0)) (TopologyByExample.StronglyConnectedSpace (sp0)) fact129 h266
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : PreconnectedSpace (sp0) := by
  have h267 : (TopologyByExample.StronglyConnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp0) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h263 : PreconnectedSpace (sp0) := propLogic0 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyConnectedSpace (sp0)) fact130 h267
  exact h263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h269 : (CompactSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h268 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic10 (CompactSpace (sp0)) (DiscreteTopology (sp0)) (TopologicalSpace.MetrizableSpace (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact126 fact103 fact121 h269
  exact h268
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared02.fact78, Shared02.fact74, Shared02.fact72, Shared02.fact67, Shared02.fact83, fact0, fact1, fact2, fact3, fact4, Shared02.fact75, fact5, fact6, fact7, fact11, fact12, Shared02.fact81, Shared02.fact80, Shared02.fact69, Shared02.fact71, Shared02.fact76, fact16, Shared02.fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared02.fact78) (dec_false Shared02.fact74) (dec_false Shared02.fact72) (dec_false Shared02.fact67) (dec_false Shared02.fact83) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared02.fact75) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_true Shared02.fact81) (dec_true Shared02.fact80) (dec_false Shared02.fact69) (dec_true Shared02.fact71) (dec_true Shared02.fact76) (dec_false fact16) (dec_false Shared02.fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared02.fact82, realises14⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact17, fact20, fact21, fact22, fact23, fact24, fact25, fact28, fact32, fact34, fact35, fact36, fact37, fact38, fact39, fact41, fact27, fact42, fact43, fact30, fact44, fact33, fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact17) (dec_true fact20) (dec_true fact21) (dec_true fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact28) (dec_false fact32) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact27) (dec_false fact42) (dec_true fact43) (dec_false fact30) (dec_false fact44) (dec_false fact33) (dec_true fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact26, realises67⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact46, fact48, fact49, fact50, fact51, fact52, fact53, fact56, fact59, fact61, fact62, fact63, fact64, fact65, fact66, fact68, fact55, fact69, fact70, fact57, fact71, fact60, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact46) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_false fact56) (dec_false fact59) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact68) (dec_false fact55) (dec_false fact69) (dec_true fact70) (dec_false fact57) (dec_false fact71) (dec_false fact60) (dec_true fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact54, realises68⟩
-- 00110110011100001011000: incidence-abelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨fact75, fact74, fact78, fact79, fact73, fact80, fact81, fact82, fact83, fact77, fact84, fact85, fact88, fact92, fact93, fact94, fact89, fact98, fact96, fact101, fact102, fact91, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false fact75) (dec_false fact74) (dec_true fact78) (dec_true fact79) (dec_false fact73) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_true fact77) (dec_true fact84) (dec_true fact85) (dec_false fact88) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact89) (dec_false fact98) (dec_true fact96) (dec_true fact101) (dec_false fact102) (dec_false fact91) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact90, realises79⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨fact107, fact108, fact110, fact111, fact112, fact113, fact104, fact114, fact115, fact103, fact116, fact117, fact118, fact122, fact123, fact124, fact119, fact128, fact126, fact131, fact132, fact121, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false fact107) (dec_false fact108) (dec_true fact110) (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact104) (dec_false fact114) (dec_false fact115) (dec_true fact103) (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact119) (dec_false fact128) (dec_true fact126) (dec_true fact131) (dec_false fact132) (dec_false fact121) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855676 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary), inferInstance, fact120, realises80⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
