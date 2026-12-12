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
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared02.fact46 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact6 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic48 _ _ Shared03.fact54 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact7 : ¬(Countable (ℕ → ℕ)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic34 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℕ → ℕ)))
private theorem fact9 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact10 : T0Space (ℕ → ℕ) :=
  propLogic1 _ _ Shared03.fact66 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact11 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic2 _ _ Shared02.fact40 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic3 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact13 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact14 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact16 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic49 _ _ Shared02.fact41 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic50 _ _ _ fact16 fact11 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → ℕ)) (h2 := h2))
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic10 _ _ Shared02.fact48 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic4 _ _ Shared03.fact52 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact20 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact22 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact54 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact23 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact59 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact24 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic51 _ _ _ _ Shared03.fact54 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (ℕ → ℕ) := by
  have h42 : Nonempty (ℕ → ℕ) := inferInstance
  exact h42
private theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h43 : Nonempty (ℕ → ℕ) := condition25
  propLogic52 _ _ _ _ _ fact21 fact22 fact23 fact24 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact27 : T1Space (ℕ → ℕ) :=
  propLogic1 _ _ Shared03.fact68 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact28 : T2Space (ℕ → ℕ) :=
  propLogic1 _ _ Shared03.fact59 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact29 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic49 _ _ Shared03.fact54 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared03.fact58 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact31 : ¬(Finite (ℕ → ℕ)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact32 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact33 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact34 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact35 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic49 _ _ Shared03.fact9 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic50 _ _ _ fact35 Shared00.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact37 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic4 _ _ Shared00.fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact38 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic6 _ _ _ Shared00.fact21 Shared00.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty (ℕ → Bool) := by
  have h66 : Nonempty (ℕ → Bool) := inferInstance
  exact h66
private theorem fact40 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h67 : Nonempty (ℕ → Bool) := condition39
  propLogic53 _ _ _ _ _ _ Shared00.fact10 Shared00.fact31 Shared00.fact34 Shared00.fact37 fact38 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact41 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic55 _ _ _ fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared01.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic55 _ _ _ fact45 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact47 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact48 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic55 _ _ _ fact47 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact49 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic56 _ _ _ Shared00.fact24 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact50 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic55 _ _ _ fact49 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact51 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic57 _ _ _ Shared01.fact34 Shared00.fact40 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact52 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic57 _ _ _ Shared01.fact1 Shared00.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact53 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic57 _ _ _ Shared01.fact2 Shared00.fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact54 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic5 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nontrivial TopologyByExample.RigidDendrite := by
  have h98 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h101 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h102 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition56
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h102
  have h100 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h100
private theorem fact58 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h99 : Nontrivial TopologyByExample.RigidDendrite := condition55
  have _h103 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition57
  propLogic58 _ _ _ _ _ Shared01.fact61 fact51 Shared01.fact58 fact54 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h106 : Nontrivial TopologyByExample.RigidDendrite := condition55
  have _h107 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition57
  propLogic59 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact61 fact51 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition61 : Nonempty TopologyByExample.RigidDendrite := by
  have h113 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h113
private theorem fact62 : ¬(PreconnectedSpace (sp0)) :=
  have _h114 : Nonempty TopologyByExample.RigidDendrite := condition61
  have _h115 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition57
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact63 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact82 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic62 _ _ _ fact62 fact63 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact65 : ¬(DiscreteTopology (sp0)) :=
  propLogic61 _ _ _ Shared01.fact70 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact66 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact62 fact65 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact67 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h125 : Nontrivial TopologyByExample.RigidDendrite := condition55
  have _h126 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition57
  propLogic63 _ _ _ _ Shared01.fact61 fact51 Shared01.fact73 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact68 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic61 _ _ _ Shared01.fact78 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact69 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h131 : Nontrivial TopologyByExample.RigidDendrite := condition55
  have _h132 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition57
  propLogic64 _ _ _ _ Shared01.fact61 fact51 Shared01.fact76 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact70 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared01.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact72 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic66 _ _ _ fact71 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic23 _ _ fact72 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact75 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic57 _ _ _ Shared01.fact31 Shared00.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact76 : T1Space (sp0) :=
  propLogic67 _ _ _ Shared03.fact124 fact75 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact77 : T2Space (sp0) :=
  propLogic67 _ _ _ Shared03.fact123 fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact78 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact111 fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact79 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic65 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic66 _ _ _ fact79 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact81 : ¬(Finite (sp0)) :=
  propLogic61 _ _ _ Shared01.fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact82 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic57 _ _ _ Shared01.fact32 Shared00.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact83 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared03.fact121 fact82 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic68 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared01.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic69 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact89 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared01.fact1 Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact90 : T2Space (sp1) :=
  propLogic70 _ _ _ Shared01.fact2 Shared02.fact29 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic5 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nontrivial Circle := by
  have h180 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h180
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h179 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition56
  have _h181 : Nontrivial Circle := condition92
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact34 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic8 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty Circle := by
  have h188 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h188
private theorem fact96 : ¬(PreconnectedSpace (sp1)) :=
  have _h187 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition56
  have _h189 : Nonempty Circle := condition95
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact97 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic72 _ _ _ Shared02.fact32 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact98 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic62 _ _ _ fact96 fact97 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact99 : ¬(DiscreteTopology (sp1)) :=
  propLogic73 _ _ _ Shared01.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic50 _ _ _ fact96 fact99 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact101 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic13 _ _ _ Shared01.fact24 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact102 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic70 _ _ _ Shared01.fact28 Shared02.fact24 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact103 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic74 _ _ _ Shared01.fact25 Shared02.fact21 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact104 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic13 _ _ _ Shared01.fact30 Shared02.fact23 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact105 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic13 _ _ _ Shared01.fact20 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact94 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact107 : T1Space (sp1) :=
  propLogic70 _ _ _ Shared01.fact31 Shared02.fact30 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact108 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic73 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact109 : ¬(Finite (sp1)) :=
  propLogic73 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact110 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared01.fact32 Shared02.fact28 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨fact1, fact3, fact8, fact12, fact2, fact0, fact4, fact14, fact15, fact17, fact5, fact18, fact19, fact9, fact26, fact13, fact27, fact28, fact29, fact16, fact30, fact11, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false fact1) (dec_false fact3) (dec_false fact8) (dec_false fact12) (dec_false fact2) (dec_false fact0) (dec_true fact4) (dec_true fact14) (dec_true fact15) (dec_false fact17) (dec_true fact5) (dec_true fact18) (dec_false fact19) (dec_true fact9) (dec_true fact26) (dec_true fact13) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_false fact16) (dec_true fact30) (dec_false fact11) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact10, realises5⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared00.fact35, Shared00.fact25, Shared00.fact22, Shared00.fact7, Shared00.fact24, Shared00.fact14, Shared00.fact21, fact33, fact34, fact36, Shared00.fact26, fact37, Shared00.fact28, Shared00.fact0, fact40, fact32, Shared00.fact37, Shared00.fact13, Shared00.fact10, fact35, Shared00.fact29, Shared00.fact6, Shared00.fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared00.fact35) (dec_false Shared00.fact25) (dec_false Shared00.fact22) (dec_false Shared00.fact7) (dec_false Shared00.fact24) (dec_true Shared00.fact14) (dec_true Shared00.fact21) (dec_true fact33) (dec_true fact34) (dec_false fact36) (dec_true Shared00.fact26) (dec_true fact37) (dec_false Shared00.fact28) (dec_true Shared00.fact0) (dec_true fact40) (dec_true fact32) (dec_true Shared00.fact37) (dec_true Shared00.fact13) (dec_true Shared00.fact10) (dec_false fact35) (dec_true Shared00.fact29) (dec_false Shared00.fact6) (dec_false Shared00.fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared00.fact4, realises28⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact42, fact44, fact46, fact48, fact50, fact58, fact59, fact60, fact64, fact66, fact67, fact68, fact69, fact70, fact73, fact74, fact76, fact77, fact78, fact62, fact80, fact65, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact64) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_true fact73) (dec_false fact74) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_false fact62) (dec_false fact80) (dec_false fact65) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact83, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact84, fact85, fact86, fact87, fact88, fact91, fact93, fact94, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact90, fact89, fact96, fact108, fact99, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact91) (dec_false fact93) (dec_false fact94) (dec_false fact98) (dec_false fact100) (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_true fact90) (dec_true fact89) (dec_false fact96) (dec_false fact108) (dec_false fact99) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact110, realises72⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
