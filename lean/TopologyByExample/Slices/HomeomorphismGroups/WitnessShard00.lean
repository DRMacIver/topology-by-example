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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)
private noncomputable abbrev sp2 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic36 _ _ Shared02.fact64 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact5 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact50 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact6 : ¬(Finite (ℕ → ℕ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic47 _ _ _ _ fact4 fact5 fact6 (fun _ _ _ ↦ «conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
private theorem fact8 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact9 : T0Space (ℕ → ℕ) :=
  propLogic36 _ _ Shared02.fact59 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact10 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic37 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic38 _ _ _ _ fact8 fact9 fact10 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact12 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact13 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact14 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic29 _ _ _ fact12 fact0 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic17 _ _ Shared02.fact52 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact19 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ Shared02.fact37 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic36 _ _ fact19 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic27 _ _ _ fact20 fact8 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact22 : T1Space (ℕ → ℕ) :=
  propLogic36 _ _ Shared02.fact61 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact23 : T2Space (ℕ → ℕ) :=
  propLogic36 _ _ Shared02.fact60 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic48 _ _ Shared02.fact42 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic48 _ _ Shared02.fact45 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic36 _ _ Shared02.fact53 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact27 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic27 _ _ _ Shared02.fact10 Shared02.fact36 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact28 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact29 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact30 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact31 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic48 _ _ Shared03.fact9 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact32 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic49 _ _ _ fact31 Shared02.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact33 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact34 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic27 _ _ _ Shared02.fact12 Shared02.fact0 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic50 _ _ _ Shared02.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact36 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic50 _ _ _ Shared02.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact37 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic50 _ _ _ Shared02.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact38 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic50 _ _ _ Shared02.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic50 _ _ _ Shared02.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact40 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic36 _ _ Shared03.fact28 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nontrivial TopologyByExample.RigidDendrite := by
  have h70 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty (ℕ → Bool) := by
  have h72 : Nonempty (ℕ → Bool) := inferInstance
  exact h72
private theorem fact43 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h71 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h73 : Nonempty (ℕ → Bool) := condition42
  propLogic51 _ _ _ _ _ Shared02.fact94 fact40 Shared02.fact91 fact27 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h76 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h77 : Nonempty (ℕ → Bool) := condition42
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact94 fact40 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty TopologyByExample.RigidDendrite := by
  have h83 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h83
private theorem fact47 : ¬(PreconnectedSpace (sp2)) :=
  have _h84 : Nonempty TopologyByExample.RigidDendrite := condition46
  have _h85 : Nonempty (ℕ → Bool) := condition42
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic54 _ _ _ Shared02.fact115 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic55 _ _ _ fact47 fact48 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact50 : ¬(DiscreteTopology (sp2)) :=
  propLogic56 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact51 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic49 _ _ _ fact47 fact50 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact52 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h95 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h96 : Nonempty (ℕ → Bool) := condition42
  propLogic57 _ _ _ _ Shared02.fact94 fact40 Shared02.fact106 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic54 _ _ _ Shared02.fact111 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact54 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h101 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h102 : Nonempty (ℕ → Bool) := condition42
  propLogic58 _ _ _ _ Shared02.fact94 fact40 Shared02.fact109 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact56 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic36 _ _ Shared03.fact23 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h109 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h110 : Nonempty (ℕ → Bool) := condition42
  propLogic59 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact99 fact56 Shared02.fact94 fact40 Shared02.fact100 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact59 : T1Space (sp2) :=
  propLogic60 _ _ _ Shared02.fact104 Shared02.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact60 : T2Space (sp2) :=
  propLogic60 _ _ _ Shared02.fact90 Shared02.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact61 : CompactSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact89 Shared02.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact62 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic60 _ _ _ Shared02.fact110 Shared02.fact26 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact63 : ¬(Finite (sp2)) :=
  propLogic56 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact64 : T0Space (sp2) :=
  propLogic60 _ _ _ Shared02.fact112 Shared02.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic62 _ _ _ fact65 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic62 _ _ _ fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact70 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic62 _ _ _ fact69 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact71 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic61 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic62 _ _ _ fact71 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact73 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic50 _ _ _ Shared02.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic62 _ _ _ fact73 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact75 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared00.fact34 fact40 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact76 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared00.fact1 Shared02.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact77 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared00.fact2 Shared02.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact78 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic27 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h157 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h158 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition79
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h158
  have h156 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h156
private theorem fact81 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h155 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h159 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition80
  propLogic63 _ _ _ _ _ Shared02.fact94 fact75 Shared02.fact91 fact78 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact82 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h162 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h163 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition80
  propLogic64 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact94 fact75 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact83 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact84 : ¬(PreconnectedSpace (sp0)) :=
  have _h169 : Nonempty TopologyByExample.RigidDendrite := condition46
  have _h170 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition80
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact85 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact115 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact86 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic55 _ _ _ fact84 fact85 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact87 : ¬(DiscreteTopology (sp0)) :=
  propLogic65 _ _ _ Shared02.fact103 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact88 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic49 _ _ _ fact84 fact87 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact89 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h180 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h181 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition80
  propLogic57 _ _ _ _ Shared02.fact94 fact75 Shared02.fact106 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact90 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact111 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact91 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h186 : Nontrivial TopologyByExample.RigidDendrite := condition41
  have _h187 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition80
  propLogic58 _ _ _ _ Shared02.fact94 fact75 Shared02.fact109 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact92 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact93 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact94 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic66 _ _ _ fact93 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact95 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact94 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact97 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared00.fact31 Shared02.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact98 : T1Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact104 fact97 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact99 : T2Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact90 fact77 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact100 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact89 fact76 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic66 _ _ _ fact101 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact103 : ¬(Finite (sp0)) :=
  propLogic65 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact104 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic60 _ _ _ Shared00.fact32 Shared02.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact105 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact112 fact104 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact108 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact109 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact110 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic69 _ _ _ Shared01.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact111 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared00.fact1 Shared01.fact0 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact112 : T2Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact2 Shared01.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact113 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic27 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition114 : Nontrivial Circle := by
  have h235 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h235
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h234 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition79
  have _h236 : Nontrivial Circle := condition114
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact34 Shared01.fact5 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty Circle := by
  have h243 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h243
private theorem fact118 : ¬(PreconnectedSpace (sp1)) :=
  have _h242 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition79
  have _h244 : Nonempty Circle := condition117
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact119 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic72 _ _ _ Shared00.fact58 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact120 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact118 fact119 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact121 : ¬(DiscreteTopology (sp1)) :=
  propLogic73 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact122 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic49 _ _ _ fact118 fact121 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact123 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact24 Shared00.fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact124 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic70 _ _ _ Shared00.fact28 Shared00.fact50 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact125 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic74 _ _ _ Shared00.fact25 Shared01.fact14 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact126 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact30 Shared00.fact49 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact127 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact20 Shared01.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact129 : T1Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact31 Shared01.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact130 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic73 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact131 : ¬(Finite (sp1)) :=
  propLogic73 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact132 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact32 Shared01.fact25 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨fact1, fact3, fact7, fact11, fact2, fact0, fact5, fact13, fact14, fact15, fact16, fact17, fact18, fact8, fact21, fact12, fact22, fact23, fact24, fact25, fact26, fact10, fact6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false fact1) (dec_false fact3) (dec_false fact7) (dec_false fact11) (dec_false fact2) (dec_false fact0) (dec_true fact5) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact8) (dec_true fact21) (dec_true fact12) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_true fact26) (dec_false fact10) (dec_false fact6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact9, realises5⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared02.fact32, Shared02.fact21, Shared02.fact18, Shared02.fact7, Shared02.fact20, fact27, Shared02.fact17, fact29, fact30, fact32, Shared02.fact22, fact33, Shared02.fact24, Shared02.fact0, fact34, fact28, Shared02.fact35, Shared02.fact36, Shared02.fact10, fact31, Shared02.fact26, Shared02.fact6, Shared02.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared02.fact32) (dec_false Shared02.fact21) (dec_false Shared02.fact18) (dec_false Shared02.fact7) (dec_false Shared02.fact20) (dec_true fact27) (dec_true Shared02.fact17) (dec_true fact29) (dec_true fact30) (dec_false fact32) (dec_true Shared02.fact22) (dec_true fact33) (dec_false Shared02.fact24) (dec_true Shared02.fact0) (dec_true fact34) (dec_true fact28) (dec_true Shared02.fact35) (dec_true Shared02.fact36) (dec_true Shared02.fact10) (dec_false fact31) (dec_true Shared02.fact26) (dec_false Shared02.fact6) (dec_false Shared02.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared02.fact4, realises28⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact35, fact36, fact37, fact38, fact39, fact43, fact44, fact45, fact49, fact51, fact52, fact53, fact54, fact55, fact57, fact58, fact59, fact60, fact61, fact47, fact62, fact50, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_false fact47) (dec_true fact62) (dec_false fact50) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact64, realises62⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact66, fact68, fact70, fact72, fact74, fact81, fact82, fact83, fact86, fact88, fact89, fact90, fact91, fact92, fact95, fact96, fact98, fact99, fact100, fact84, fact102, fact87, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_true fact95) (dec_false fact96) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_false fact84) (dec_false fact102) (dec_false fact87) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact105, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact106, fact107, fact108, fact109, fact110, fact113, fact115, fact116, fact120, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact112, fact111, fact118, fact130, fact121, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact113) (dec_false fact115) (dec_false fact116) (dec_false fact120) (dec_false fact122) (dec_true fact123) (dec_true fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_true fact129) (dec_true fact112) (dec_true fact111) (dec_false fact118) (dec_false fact130) (dec_false fact121) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact132, realises72⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
