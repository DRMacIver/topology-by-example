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
private noncomputable abbrev sp0 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private noncomputable abbrev sp1 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ _ Shared03.fact4 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
private theorem fact9 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic53 _ _ _ Shared03.fact10 Shared03.fact17 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic79 _ _ _ _ _ Shared03.fact4 fact9 fact10 fact1 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h21 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h21
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty (Set.Ico (0 : ℝ) 1) := condition14
  propLogic9 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic17 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact18 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic26 _ _ _ Shared02.fact76 Shared02.fact68 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact19 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic0 _ _ _ Shared02.fact72 Shared02.fact65 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact20 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic9 _ _ fact19 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic9 _ _ fact18 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic9 _ _ Shared02.fact74 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic87 _ _ _ Shared02.fact62 Shared02.fact68 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic0 _ _ _ Shared02.fact72 Shared02.fact66 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact25 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic71 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nontrivial TopologyByExample.FourPointCrown := by
  have h42 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty Bool := by
  have h45 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h45
  have h44 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h45
    exact (inferInstance))
  exact h44
private theorem fact28 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h43 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h46 : Nonempty Bool := condition27
  propLogic91 _ _ _ _ _ Shared02.fact61 Shared02.fact57 Shared02.fact63 Shared02.fact41 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact29 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h49 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h50 : Nonempty Bool := condition27
  propLogic91 _ _ _ _ _ Shared02.fact61 Shared02.fact57 Shared02.fact64 Shared02.fact42 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h53 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h54 : Nonempty Bool := condition27
  propLogic92 _ _ _ _ _ Shared02.fact61 Shared02.fact57 fact17 Shared02.fact31 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h57 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h58 : Nonempty Bool := condition27
  propLogic91 _ _ _ _ _ Shared02.fact61 Shared02.fact57 Shared02.fact71 Shared02.fact56 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h61 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h62 : Nonempty Bool := condition27
  propLogic92 _ _ _ _ _ Shared02.fact61 Shared02.fact57 Shared02.fact60 Shared02.fact37 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h65 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h66 : Nonempty Bool := condition27
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact61 Shared02.fact57 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact34 : T0Space (sp0) :=
  propLogic75 _ _ _ Shared02.fact72 Shared02.fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact35 : ¬(T1Space (sp0)) :=
  propLogic94 _ _ _ Shared02.fact65 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty TopologyByExample.FourPointCrown := by
  have h76 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h76
private theorem fact38 : ¬(PreconnectedSpace (sp0)) :=
  have _h77 : Nonempty TopologyByExample.FourPointCrown := condition37
  have _h78 : Nonempty Bool := condition27
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact39 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact78 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic55 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic28 _ _ _ Shared02.fact69 Shared02.fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact74 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic95 _ _ _ Shared02.fact70 Shared02.fact45 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic96 _ _ _ _ _ _ _ Shared02.fact77 Shared02.fact52 Shared02.fact76 Shared02.fact68 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact47 : ¬(T2Space (sp0)) :=
  propLogic94 _ _ _ Shared02.fact66 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact34 fact47 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact49 : CompactSpace (sp0) :=
  propLogic75 _ _ _ Shared02.fact59 Shared02.fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact50 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact67 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact51 : ¬(DiscreteTopology (sp0)) :=
  propLogic94 _ _ _ Shared02.fact68 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact52 : Finite (sp0) :=
  propLogic75 _ _ _ Shared02.fact58 Shared02.fact34 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty Unit := by
  have h111 : Nonempty Unit := inferInstance
  exact h111
private theorem fact55 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h110 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h112 : Nonempty Unit := condition54
  propLogic98 _ _ _ _ _ Shared02.fact61 Shared01.fact60 Shared02.fact63 Shared01.fact47 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact56 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h115 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h116 : Nonempty Unit := condition54
  propLogic98 _ _ _ _ _ Shared02.fact61 Shared01.fact60 Shared02.fact64 Shared01.fact44 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h119 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h120 : Nonempty Unit := condition54
  propLogic35 _ _ _ _ _ Shared02.fact61 Shared01.fact60 fact17 Shared01.fact36 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact58 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h123 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h124 : Nonempty Unit := condition54
  propLogic98 _ _ _ _ _ Shared02.fact61 Shared01.fact60 Shared02.fact71 Shared01.fact59 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h127 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h128 : Nonempty Unit := condition54
  propLogic35 _ _ _ _ _ Shared02.fact61 Shared01.fact60 Shared02.fact60 Shared01.fact40 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h131 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h132 : Nonempty Unit := condition54
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact61 Shared01.fact60 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact61 : T0Space (sp1) :=
  propLogic39 _ _ _ Shared02.fact72 Shared01.fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact62 : ¬(T1Space (sp1)) :=
  propLogic54 _ _ _ Shared02.fact65 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic0 _ _ _ fact61 fact62 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact64 : ¬(PreconnectedSpace (sp1)) :=
  have _h142 : Nonempty TopologyByExample.FourPointCrown := condition37
  have _h143 : Nonempty Unit := condition54
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact65 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic54 _ _ _ Shared02.fact78 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact68 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic53 _ _ _ Shared02.fact69 Shared01.fact48 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact69 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic54 _ _ _ Shared02.fact74 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact70 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h155 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h156 : Nonempty Unit := condition54
  propLogic100 _ _ _ _ Shared02.fact61 Shared01.fact60 Shared01.fact49 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact71 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact69 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic101 _ _ _ _ _ _ _ Shared02.fact77 Shared01.fact53 Shared02.fact76 Shared02.fact68 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact73 : ¬(T2Space (sp1)) :=
  propLogic54 _ _ _ Shared02.fact66 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic0 _ _ _ fact61 fact73 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact75 : CompactSpace (sp1) :=
  propLogic39 _ _ _ Shared02.fact59 Shared01.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic54 _ _ _ Shared02.fact67 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact77 : ¬(DiscreteTopology (sp1)) :=
  propLogic54 _ _ _ Shared02.fact68 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact78 : Finite (sp1) :=
  propLogic39 _ _ _ Shared02.fact58 Shared01.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared03.fact11, Shared03.fact7, Shared03.fact5, Shared03.fact0, Shared03.fact16, fact0, fact1, fact2, fact3, fact4, Shared03.fact8, fact5, fact6, fact7, fact11, fact12, Shared03.fact14, Shared03.fact13, Shared03.fact2, Shared03.fact4, Shared03.fact9, fact16, Shared03.fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared03.fact11) (dec_false Shared03.fact7) (dec_false Shared03.fact5) (dec_false Shared03.fact0) (dec_false Shared03.fact16) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared03.fact8) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_true Shared03.fact14) (dec_true Shared03.fact13) (dec_false Shared03.fact2) (dec_true Shared03.fact4) (dec_true Shared03.fact9) (dec_false fact16) (dec_false Shared03.fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared03.fact15, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared02.fact75, Shared02.fact63, Shared02.fact64, fact17, Shared02.fact71, Shared02.fact60, fact18, fact19, fact20, fact21, Shared02.fact69, Shared02.fact74, Shared02.fact70, fact22, fact23, fact24, Shared02.fact65, Shared02.fact66, Shared02.fact59, Shared02.fact61, Shared02.fact67, Shared02.fact68, Shared02.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared02.fact75) (dec_true Shared02.fact63) (dec_true Shared02.fact64) (dec_true fact17) (dec_true Shared02.fact71) (dec_true Shared02.fact60) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true Shared02.fact69) (dec_false Shared02.fact74) (dec_false Shared02.fact70) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false Shared02.fact65) (dec_false Shared02.fact66) (dec_true Shared02.fact59) (dec_true Shared02.fact61) (dec_false Shared02.fact67) (dec_false Shared02.fact68) (dec_true Shared02.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared02.fact72, realises45⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact25, fact28, fact29, fact30, fact31, fact32, fact33, fact36, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact48, fact35, fact47, fact49, fact38, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact25) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_false fact33) (dec_false fact36) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact35) (dec_false fact47) (dec_true fact49) (dec_false fact38) (dec_false fact50) (dec_false fact51) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact34, realises65⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact53, fact55, fact56, fact57, fact58, fact59, fact60, fact63, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact74, fact62, fact73, fact75, fact64, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact53) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact62) (dec_false fact73) (dec_true fact75) (dec_false fact64) (dec_false fact76) (dec_false fact77) (dec_true fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact61, realises66⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
