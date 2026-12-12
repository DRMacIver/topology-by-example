/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
public import TopologyByExample.Spaces.AppertSpace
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
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic13 _ _ Shared02.fact63 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
private theorem fact5 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact6 : ¬(Finite (ℕ → ℕ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic48 _ _ _ _ fact4 fact5 fact6 (fun _ _ _ ↦ «conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
private theorem fact8 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact9 : T0Space (ℕ → ℕ) :=
  propLogic13 _ _ Shared02.fact58 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact10 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic14 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic15 _ _ _ _ fact8 fact9 fact10 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact12 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact13 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact14 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic35 _ _ _ fact12 fact0 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic18 _ _ Shared02.fact51 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact19 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic13 _ _ fact19 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic16 _ _ _ fact20 fact8 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact22 : T1Space (ℕ → ℕ) :=
  propLogic13 _ _ Shared02.fact60 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact23 : T2Space (ℕ → ℕ) :=
  propLogic13 _ _ Shared02.fact59 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic49 _ _ Shared02.fact41 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic49 _ _ Shared02.fact44 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic13 _ _ Shared02.fact52 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact27 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact28 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact29 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact30 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic49 _ _ Shared03.fact9 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact31 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic50 _ _ _ fact30 Shared00.fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact32 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared00.fact35 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact33 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic16 _ _ _ Shared00.fact51 Shared00.fact35 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic52 _ _ _ fact34 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact36 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact37 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic52 _ _ _ fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact38 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic52 _ _ _ fact38 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact40 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic51 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic52 _ _ _ fact40 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact42 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic53 _ _ _ Shared00.fact59 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic52 _ _ _ fact42 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact44 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ Shared00.fact34 Shared00.fact75 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact45 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ Shared00.fact1 Shared00.fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact46 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ Shared00.fact2 Shared00.fact48 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact47 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic16 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nontrivial TopologyByExample.RigidDendrite := by
  have h84 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h87 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h88 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition49
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h88
  have h86 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h86
private theorem fact51 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h85 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h89 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition50
  propLogic55 _ _ _ _ _ Shared02.fact95 fact44 Shared02.fact92 fact47 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h92 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h93 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition50
  propLogic56 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact95 fact44 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty TopologyByExample.RigidDendrite := by
  have h99 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h99
private theorem fact55 : ¬(PreconnectedSpace (sp0)) :=
  have _h100 : Nonempty TopologyByExample.RigidDendrite := condition54
  have _h101 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition50
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact56 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic58 _ _ _ Shared02.fact116 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact57 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic59 _ _ _ fact55 fact56 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact58 : ¬(DiscreteTopology (sp0)) :=
  propLogic58 _ _ _ Shared02.fact104 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact55 fact58 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact60 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h111 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h112 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition50
  propLogic60 _ _ _ _ Shared02.fact95 fact44 Shared02.fact107 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic58 _ _ _ Shared02.fact112 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact62 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h117 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h118 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition50
  propLogic61 _ _ _ _ Shared02.fact95 fact44 Shared02.fact110 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact63 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact61 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact64 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact65 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic63 _ _ _ fact64 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact66 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact65 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ Shared00.fact31 Shared00.fact72 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact69 : T1Space (sp0) :=
  propLogic64 _ _ _ Shared02.fact105 fact68 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact70 : T2Space (sp0) :=
  propLogic64 _ _ _ Shared02.fact91 fact46 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact71 : CompactSpace (sp0) :=
  propLogic64 _ _ _ Shared02.fact90 fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact72 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic62 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact73 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic63 _ _ _ fact72 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact74 : ¬(Finite (sp0)) :=
  propLogic58 _ _ _ Shared02.fact106 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact75 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic54 _ _ _ Shared00.fact32 Shared00.fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact76 : T0Space (sp0) :=
  propLogic64 _ _ _ Shared02.fact113 fact75 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact78 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic65 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact79 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic65 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact80 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic65 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact81 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic66 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact82 : CompactSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact1 Shared02.fact0 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact83 : T2Space (sp1) :=
  propLogic67 _ _ _ Shared00.fact2 Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact84 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic16 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nontrivial Circle := by
  have h166 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h166
private theorem fact86 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h165 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition49
  have _h167 : Nontrivial Circle := condition85
  propLogic68 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact34 Shared02.fact5 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact87 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty Circle := by
  have h174 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h174
private theorem fact89 : ¬(PreconnectedSpace (sp1)) :=
  have _h173 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition49
  have _h175 : Nonempty Circle := condition88
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact90 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic69 _ _ _ Shared00.fact99 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact91 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic59 _ _ _ fact89 fact90 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact92 : ¬(DiscreteTopology (sp1)) :=
  propLogic70 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact93 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic50 _ _ _ fact89 fact92 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact24 Shared00.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact95 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic67 _ _ _ Shared00.fact28 Shared00.fact91 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact96 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic71 _ _ _ Shared00.fact25 Shared02.fact14 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact97 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact30 Shared00.fact90 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact98 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact20 Shared02.fact24 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact100 : T1Space (sp1) :=
  propLogic67 _ _ _ Shared00.fact31 Shared02.fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic70 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact102 : ¬(Finite (sp1)) :=
  propLogic70 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact103 : T0Space (sp1) :=
  propLogic67 _ _ _ Shared00.fact32 Shared02.fact25 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact104 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
private theorem fact105 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
private theorem fact106 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
private theorem fact107 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
private theorem fact108 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
private theorem fact109 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
private theorem fact110 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogic72 _ _ _ _ fact105 fact108 fact110 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact112 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic5 _ _ _ fact108 fact110 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact113 : ¬(Finite TopologyByExample.Appert) :=
  propLogic11 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
private theorem fact114 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic72 _ _ _ _ fact105 fact108 fact113 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
private theorem fact115 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
private theorem fact116 : NormalSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
private theorem fact117 : Countable TopologyByExample.Appert := inferInstance
private theorem fact118 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
private theorem fact119 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
private theorem fact120 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic73 _ _ _ _ _ fact116 fact107 fact118 fact119 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
private theorem fact121 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
private theorem fact122 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic74 _ _ _ _ _ fact120 fact107 fact121 fact113 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-t2-few-orbits-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
private theorem fact123 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic75 _ _ _ _ fact105 fact108 fact113 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
private theorem fact124 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
private theorem fact125 : RegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
private theorem fact126 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic76 _ _ _ _ fact125 fact105 fact113 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
private theorem fact127 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
private theorem fact128 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogic12 _ _ _ fact105 fact127 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert) :=
  propLogic77 _ _ _ fact105 fact110 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Appert)))
private theorem fact131 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact130 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.Appert)))
private theorem fact132 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic5 _ _ _ fact119 fact110 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact133 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic50 _ _ _ fact132 fact110 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact134 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic78 _ _ fact104 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
private theorem fact135 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Appert)))
private theorem fact136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact134 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
private theorem fact137 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert) :=
  propLogic79 _ _ _ fact117 fact110 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact138 : ¬(Subsingleton TopologyByExample.Appert) :=
  propLogic11 _ _ fact110 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert) :=
  propLogic25 _ _ _ fact135 fact138 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Appert)))
private theorem fact140 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic80 _ _ _ _ fact127 fact108 fact110 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact141 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
private theorem fact142 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic16 _ _ _ fact127 fact108 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
private theorem fact143 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact142 fact110 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact144 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
private theorem fact145 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
private theorem fact146 : T0Space TopologyByExample.Appert :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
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
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared00.fact70, Shared00.fact60, Shared00.fact57, Shared00.fact42, Shared00.fact59, Shared00.fact49, Shared00.fact56, fact28, fact29, fact31, Shared00.fact61, fact32, Shared00.fact63, Shared00.fact35, fact33, fact27, Shared00.fact72, Shared00.fact48, Shared00.fact45, fact30, Shared00.fact64, Shared00.fact41, Shared00.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared00.fact70) (dec_false Shared00.fact60) (dec_false Shared00.fact57) (dec_false Shared00.fact42) (dec_false Shared00.fact59) (dec_true Shared00.fact49) (dec_true Shared00.fact56) (dec_true fact28) (dec_true fact29) (dec_false fact31) (dec_true Shared00.fact61) (dec_true fact32) (dec_false Shared00.fact63) (dec_true Shared00.fact35) (dec_true fact33) (dec_true fact27) (dec_true Shared00.fact72) (dec_true Shared00.fact48) (dec_true Shared00.fact45) (dec_false fact30) (dec_true Shared00.fact64) (dec_false Shared00.fact41) (dec_false Shared00.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared00.fact39, realises28⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact35, fact37, fact39, fact41, fact43, fact51, fact52, fact53, fact57, fact59, fact60, fact61, fact62, fact63, fact66, fact67, fact69, fact70, fact71, fact55, fact73, fact58, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_true fact66) (dec_false fact67) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact55) (dec_false fact73) (dec_false fact58) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact76, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact77, fact78, fact79, fact80, fact81, fact84, fact86, fact87, fact91, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact83, fact82, fact89, fact101, fact92, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact84) (dec_false fact86) (dec_false fact87) (dec_false fact91) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_true fact100) (dec_true fact83) (dec_true fact82) (dec_false fact89) (dec_false fact101) (dec_false fact92) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact103, realises72⟩
-- 00000100001010001100000: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(TopologyByExample.RigidSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert)) ∧ (T1Space TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(PreconnectedSpace TopologyByExample.Appert)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert)) ∧ (¬(DiscreteTopology TopologyByExample.Appert)) ∧ (¬(Finite TopologyByExample.Appert)) := ⟨fact111, fact114, fact122, fact123, fact126, fact128, fact129, fact130, fact131, fact133, fact121, fact134, fact135, fact136, fact137, fact139, fact108, fact107, fact141, fact132, fact145, fact110, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (201760 : Nat).testBit i.val) :=
  Core.mk_realises 201760 (dec_false fact111) (dec_false fact114) (dec_false fact122) (dec_false fact123) (dec_false fact126) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_true fact121) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_true fact108) (dec_true fact107) (dec_false fact141) (dec_false fact132) (dec_false fact145) (dec_false fact110) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Appert), inferInstance, fact146, realises85⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
