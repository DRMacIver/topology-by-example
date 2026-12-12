/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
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
private noncomputable abbrev sp0 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic15 _ _ _ Shared01.fact39 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
private theorem fact9 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic76 _ _ _ Shared01.fact45 Shared01.fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic94 _ _ _ _ _ Shared01.fact39 fact9 fact10 fact1 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h21 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h21
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty (Set.Ico (0 : ℝ) 1) := condition14
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic33 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic120 _ _ _ Shared02.fact72 Shared02.fact77 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact18 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ fact17 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact19 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic121 _ _ _ _ Shared02.fact55 Shared02.fact81 Shared02.fact76 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact20 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact21 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic122 _ _ _ Shared02.fact54 Shared02.fact66 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic6 _ _ Shared02.fact80 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic33 _ _ _ fact21 Shared02.fact66 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty Unit := by
  have h40 : Nonempty Unit := inferInstance
  exact h40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nontrivial TopologyByExample.RigidDendrite := by
  have h42 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h42
private theorem fact26 : TopologyByExample.RigidSpace (sp0) :=
  have _h41 : Nonempty Unit := condition24
  have _h43 : Nontrivial TopologyByExample.RigidDendrite := condition25
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact25 Shared01.fact60 Shared00.fact0 Shared03.fact100 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.RigidDendrite := by
  have h47 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h47
private theorem fact28 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h46 : Nonempty Unit := condition24
  have _h48 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic124 _ _ _ _ _ Shared00.fact7 Shared00.fact12 Shared01.fact67 Shared01.fact74 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact29 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h51 : Nonempty Unit := condition24
  have _h52 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic78 _ _ _ _ _ Shared00.fact7 Shared00.fact9 Shared01.fact68 Shared01.fact74 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h55 : Nonempty Unit := condition24
  have _h56 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic78 _ _ _ _ _ Shared00.fact7 Shared00.fact1 Shared01.fact54 Shared01.fact74 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h59 : Nonempty Unit := condition24
  have _h60 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic125 _ _ _ _ _ Shared00.fact7 Shared00.fact24 Shared01.fact79 Shared01.fact74 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h63 : Nonempty Unit := condition24
  have _h64 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic78 _ _ _ _ _ Shared00.fact7 Shared00.fact5 Shared01.fact57 Shared01.fact74 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h67 : Nonempty Unit := condition24
  have _h68 : Nontrivial TopologyByExample.RigidDendrite := condition25
  propLogic69 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact25 Shared01.fact60 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact35 : ¬(PreconnectedSpace (sp0)) :=
  have _h74 : Nonempty Unit := condition24
  have _h75 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact36 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic70 _ _ _ Shared01.fact81 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic60 _ _ _ fact35 fact36 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact38 : ¬(DiscreteTopology (sp0)) :=
  propLogic70 _ _ _ Shared01.fact69 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic48 _ _ _ fact35 fact38 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact40 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h85 : Nonempty Unit := condition24
  have _h86 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic112 _ _ _ _ Shared00.fact7 Shared01.fact74 Shared01.fact72 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic70 _ _ _ Shared01.fact77 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h91 : Nonempty Unit := condition24
  have _h92 : Nonempty TopologyByExample.RigidDendrite := condition27
  propLogic79 _ _ _ _ Shared00.fact7 Shared00.fact14 Shared01.fact74 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h97 : Nonempty Unit := condition24
  have _h98 : Nontrivial TopologyByExample.RigidDendrite := condition25
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact19 Shared03.fact98 Shared00.fact25 Shared01.fact60 Shared01.fact66 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact46 : T1Space (sp0) :=
  propLogic68 _ _ _ Shared00.fact23 Shared03.fact104 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : T2Space (sp0) :=
  propLogic68 _ _ _ Shared00.fact22 Shared03.fact103 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : CompactSpace (sp0) :=
  propLogic68 _ _ _ Shared00.fact4 Shared03.fact91 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic68 _ _ _ Shared00.fact15 Shared03.fact94 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : ¬(Finite (sp0)) :=
  propLogic70 _ _ _ Shared01.fact71 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : T0Space (sp0) :=
  propLogic68 _ _ _ Shared00.fact21 Shared03.fact101 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact53 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact54 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact55 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic0 _ _ Shared00.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact56 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic2 _ _ Shared00.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact57 : PreconnectedSpace Unit :=
  propLogic0 _ _ Shared00.fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact58 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact59 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact61 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic127 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact62 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic127 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact63 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic127 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact64 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic45 _ _ Shared03.fact61 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact65 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic4 _ _ _ fact64 Shared03.fact90 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact66 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic31 _ _ _ fact65 Shared03.fact83 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact67 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition68 : Nonempty (OnePoint ℕ) := by
  have h143 : Nonempty (OnePoint ℕ) := inferInstance
  exact h143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty ℕ := by
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  have h145 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h146
    exact (inferInstance))
  exact h145
private theorem fact70 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h144 : Nonempty (OnePoint ℕ) := condition68
  have _h147 : Nonempty ℕ := condition69
  propLogic128 _ _ _ fact66 fact67 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact73 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h155 : Nonempty (OnePoint ℕ) := condition68
  have _h156 : Nonempty ℕ := condition69
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact74 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic95 _ _ _ Shared03.fact83 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact75 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic48 _ _ _ fact73 fact74 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact77 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact78 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact79 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact80 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact81 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic119 _ _ _ _ _ _ _ Shared03.fact87 fact81 fact64 Shared03.fact83 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact83 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic33 _ _ _ fact78 fact83 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact85 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic129 _ _ _ Shared03.fact90 Shared03.fact65 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact86 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic129 _ _ _ Shared03.fact86 Shared03.fact64 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact87 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic130 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact88 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic129 _ _ _ Shared03.fact88 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact89 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact90 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic129 _ _ _ Shared03.fact89 Shared03.fact63 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared01.fact46, Shared01.fact42, Shared01.fact40, Shared01.fact35, Shared01.fact51, fact0, fact1, fact2, fact3, fact4, Shared01.fact43, fact5, fact6, fact7, fact11, fact12, Shared01.fact49, Shared01.fact48, Shared01.fact37, Shared01.fact39, Shared01.fact44, fact16, Shared01.fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared01.fact46) (dec_false Shared01.fact42) (dec_false Shared01.fact40) (dec_false Shared01.fact35) (dec_false Shared01.fact51) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared01.fact43) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_true Shared01.fact49) (dec_true Shared01.fact48) (dec_false Shared01.fact37) (dec_true Shared01.fact39) (dec_true Shared01.fact44) (dec_false fact16) (dec_false Shared01.fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared01.fact50, realises14⟩
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared02.fact54, Shared02.fact72, Shared02.fact73, Shared02.fact55, Shared02.fact82, Shared02.fact57, fact17, fact18, fact19, fact20, Shared02.fact78, Shared02.fact80, fact21, fact22, Shared02.fact71, fact23, Shared02.fact63, Shared02.fact62, Shared02.fact56, Shared02.fact61, Shared02.fact79, Shared02.fact76, Shared02.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared02.fact54) (dec_true Shared02.fact72) (dec_true Shared02.fact73) (dec_true Shared02.fact55) (dec_true Shared02.fact82) (dec_true Shared02.fact57) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false Shared02.fact78) (dec_false Shared02.fact80) (dec_true fact21) (dec_false fact22) (dec_false Shared02.fact71) (dec_false fact23) (dec_true Shared02.fact63) (dec_true Shared02.fact62) (dec_false Shared02.fact56) (dec_true Shared02.fact61) (dec_true Shared02.fact79) (dec_false Shared02.fact76) (dec_false Shared02.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared02.fact81, realises51⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact26, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact37, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact35, fact49, fact38, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact26) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_false fact35) (dec_true fact49) (dec_false fact38) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact51, realises52⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared00.fact0, Shared00.fact12, Shared00.fact9, Shared00.fact1, Shared00.fact24, Shared00.fact5, fact54, fact53, fact55, fact56, Shared00.fact13, Shared00.fact16, Shared00.fact14, Shared00.fact20, Shared00.fact8, fact52, Shared00.fact23, Shared00.fact22, Shared00.fact4, fact57, Shared00.fact15, Shared00.fact7, Shared00.fact11⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared00.fact0) (dec_true Shared00.fact12) (dec_true Shared00.fact9) (dec_true Shared00.fact1) (dec_true Shared00.fact24) (dec_true Shared00.fact5) (dec_true fact54) (dec_true fact53) (dec_true fact55) (dec_true fact56) (dec_true Shared00.fact13) (dec_true Shared00.fact16) (dec_true Shared00.fact14) (dec_true Shared00.fact20) (dec_true Shared00.fact8) (dec_true fact52) (dec_true Shared00.fact23) (dec_true Shared00.fact22) (dec_true Shared00.fact4) (dec_true fact57) (dec_true Shared00.fact15) (dec_true Shared00.fact7) (dec_true Shared00.fact11)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared00.fact21, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact59, fact60, fact61, fact62, fact63, fact58, fact70, fact71, fact72, fact75, fact76, fact77, fact78, fact79, fact82, fact84, fact85, fact86, fact87, fact73, fact88, fact74, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact58) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact82) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact73) (dec_true fact88) (dec_false fact74) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact90, realises59⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
