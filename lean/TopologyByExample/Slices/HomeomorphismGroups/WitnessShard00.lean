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
private theorem fact4 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ Shared02.fact50 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact6 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic46 _ _ Shared02.fact42 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact7 : ¬(Countable (ℕ → ℕ)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic47 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℕ → ℕ)))
private theorem fact9 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact10 : T0Space (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact59 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact11 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic36 _ _ Shared02.fact44 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic37 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact13 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact14 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic18 _ _ _ fact13 fact0 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic23 _ _ Shared02.fact52 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact19 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ Shared02.fact37 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic35 _ _ fact19 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact58 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact22 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact63 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact23 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic48 _ _ _ _ Shared02.fact42 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (ℕ → ℕ) := by
  have h40 : Nonempty (ℕ → ℕ) := inferInstance
  exact h40
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h41 : Nonempty (ℕ → ℕ) := condition24
  propLogic49 _ _ _ _ _ fact20 fact21 fact22 fact23 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact26 : T1Space (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact61 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact27 : T2Space (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact60 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared02.fact42 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared02.fact45 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic35 _ _ Shared02.fact53 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact31 : ¬(Finite (ℕ → ℕ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic16 _ _ _ Shared02.fact10 Shared02.fact36 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact33 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact34 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact35 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact36 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact9 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact37 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic51 _ _ _ fact36 Shared02.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact38 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ Shared02.fact17 Shared02.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty (ℕ → Bool) := by
  have h68 : Nonempty (ℕ → Bool) := inferInstance
  exact h68
private theorem fact41 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h69 : Nonempty (ℕ → Bool) := condition40
  propLogic52 _ _ _ _ _ _ Shared02.fact10 Shared02.fact28 Shared02.fact31 Shared02.fact35 fact39 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ _ Shared02.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact44 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ _ Shared02.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact45 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ _ Shared02.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact46 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact47 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic35 _ _ Shared03.fact28 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nontrivial TopologyByExample.RigidDendrite := by
  have h84 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h84
private theorem fact49 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h85 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h86 : Nonempty (ℕ → Bool) := condition40
  propLogic54 _ _ _ _ _ Shared02.fact92 fact47 Shared02.fact89 fact32 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h89 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h90 : Nonempty (ℕ → Bool) := condition40
  propLogic55 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact92 fact47 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty TopologyByExample.RigidDendrite := by
  have h96 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h96
private theorem fact53 : ¬(PreconnectedSpace (sp2)) :=
  have _h97 : Nonempty TopologyByExample.RigidDendrite := condition52
  have _h98 : Nonempty (ℕ → Bool) := condition40
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact54 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic57 _ _ _ Shared02.fact113 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact55 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic58 _ _ _ fact53 fact54 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact56 : ¬(DiscreteTopology (sp2)) :=
  propLogic59 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact57 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic51 _ _ _ fact53 fact56 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact58 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h108 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h109 : Nonempty (ℕ → Bool) := condition40
  propLogic60 _ _ _ _ Shared02.fact92 fact47 Shared02.fact104 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact59 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic57 _ _ _ Shared02.fact109 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact60 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h114 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h115 : Nonempty (ℕ → Bool) := condition40
  propLogic61 _ _ _ _ Shared02.fact92 fact47 Shared02.fact107 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact61 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact59 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact62 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic35 _ _ Shared03.fact23 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h122 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h123 : Nonempty (ℕ → Bool) := condition40
  propLogic62 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact97 fact62 Shared02.fact92 fact47 Shared02.fact98 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact65 : T1Space (sp2) :=
  propLogic63 _ _ _ Shared02.fact102 Shared02.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact66 : T2Space (sp2) :=
  propLogic63 _ _ _ Shared02.fact88 Shared02.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact67 : CompactSpace (sp2) :=
  propLogic63 _ _ _ Shared02.fact87 Shared02.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact68 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic63 _ _ _ Shared02.fact108 Shared02.fact26 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact69 : ¬(Finite (sp2)) :=
  propLogic59 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact70 : T0Space (sp2) :=
  propLogic63 _ _ _ Shared02.fact110 Shared02.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact71 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact72 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic65 _ _ _ fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact73 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact74 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ fact73 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact75 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact76 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ fact75 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact77 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic64 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact78 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ fact77 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact79 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact80 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ fact79 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact81 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact34 fact47 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact82 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact1 Shared02.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact83 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact2 Shared02.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact84 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic16 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h170 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h171 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition85
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h171
  have h169 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h169
private theorem fact87 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h168 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h172 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition86
  propLogic66 _ _ _ _ _ Shared02.fact92 fact81 Shared02.fact89 fact84 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h175 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h176 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition86
  propLogic67 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact92 fact81 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact90 : ¬(PreconnectedSpace (sp0)) :=
  have _h182 : Nonempty TopologyByExample.RigidDendrite := condition52
  have _h183 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition86
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact91 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic68 _ _ _ Shared02.fact113 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic58 _ _ _ fact90 fact91 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact93 : ¬(DiscreteTopology (sp0)) :=
  propLogic68 _ _ _ Shared02.fact101 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact94 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic51 _ _ _ fact90 fact93 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact95 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h193 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h194 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition86
  propLogic60 _ _ _ _ Shared02.fact92 fact81 Shared02.fact104 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact96 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic68 _ _ _ Shared02.fact109 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact97 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h199 : Nontrivial TopologyByExample.RigidDendrite := condition48
  have _h200 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition86
  propLogic61 _ _ _ _ Shared02.fact92 fact81 Shared02.fact107 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact98 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact96 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact99 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact100 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic69 _ _ _ fact99 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact101 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact100 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact103 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact31 Shared02.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact104 : T1Space (sp0) :=
  propLogic70 _ _ _ Shared02.fact102 fact103 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact105 : T2Space (sp0) :=
  propLogic70 _ _ _ Shared02.fact88 fact83 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact106 : CompactSpace (sp0) :=
  propLogic70 _ _ _ Shared02.fact87 fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic57 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact108 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic69 _ _ _ fact107 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact109 : ¬(Finite (sp0)) :=
  propLogic68 _ _ _ Shared02.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact110 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic63 _ _ _ Shared00.fact32 Shared02.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact111 : T0Space (sp0) :=
  propLogic70 _ _ _ Shared02.fact110 fact110 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact112 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic71 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact113 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic71 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact114 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic71 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact115 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic71 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact116 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic72 _ _ _ Shared00.fact57 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact117 : CompactSpace (sp1) :=
  propLogic73 _ _ _ Shared00.fact1 Shared00.fact37 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact118 : T2Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact2 Shared00.fact55 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact119 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic16 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition120 : Nontrivial Circle := by
  have h248 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h248
private theorem fact121 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h247 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition85
  have _h249 : Nontrivial Circle := condition120
  propLogic74 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact34 Shared00.fact39 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact122 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty Circle := by
  have h256 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h256
private theorem fact124 : ¬(PreconnectedSpace (sp1)) :=
  have _h255 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition85
  have _h257 : Nonempty Circle := condition123
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact125 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic75 _ _ _ Shared00.fact59 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact126 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ fact124 fact125 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact127 : ¬(DiscreteTopology (sp1)) :=
  propLogic76 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact128 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic51 _ _ _ fact124 fact127 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact129 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic44 _ _ _ Shared00.fact24 Shared00.fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact130 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic73 _ _ _ Shared00.fact28 Shared00.fact50 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact131 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic77 _ _ _ Shared00.fact25 Shared00.fact47 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact132 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic44 _ _ _ Shared00.fact30 Shared00.fact49 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact133 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic44 _ _ _ Shared00.fact20 Shared00.fact41 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact135 : T1Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact31 Shared00.fact56 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact136 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic76 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact137 : ¬(Finite (sp1)) :=
  propLogic76 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact138 : T0Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact32 Shared00.fact54 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨fact1, fact3, fact8, fact12, fact2, fact0, fact4, fact14, fact15, fact16, fact5, fact17, fact18, fact9, fact25, fact13, fact26, fact27, fact28, fact29, fact30, fact11, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false fact1) (dec_false fact3) (dec_false fact8) (dec_false fact12) (dec_false fact2) (dec_false fact0) (dec_true fact4) (dec_true fact14) (dec_true fact15) (dec_false fact16) (dec_true fact5) (dec_true fact17) (dec_false fact18) (dec_true fact9) (dec_true fact25) (dec_true fact13) (dec_true fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_false fact11) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact10, realises5⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared02.fact32, Shared02.fact21, Shared02.fact18, Shared02.fact7, Shared02.fact20, fact32, Shared02.fact17, fact34, fact35, fact37, Shared02.fact22, fact38, Shared02.fact24, Shared02.fact0, fact41, fact33, Shared02.fact35, Shared02.fact36, Shared02.fact10, fact36, Shared02.fact26, Shared02.fact6, Shared02.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared02.fact32) (dec_false Shared02.fact21) (dec_false Shared02.fact18) (dec_false Shared02.fact7) (dec_false Shared02.fact20) (dec_true fact32) (dec_true Shared02.fact17) (dec_true fact34) (dec_true fact35) (dec_false fact37) (dec_true Shared02.fact22) (dec_true fact38) (dec_false Shared02.fact24) (dec_true Shared02.fact0) (dec_true fact41) (dec_true fact33) (dec_true Shared02.fact35) (dec_true Shared02.fact36) (dec_true Shared02.fact10) (dec_false fact36) (dec_true Shared02.fact26) (dec_false Shared02.fact6) (dec_false Shared02.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared02.fact4, realises28⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact42, fact43, fact44, fact45, fact46, fact49, fact50, fact51, fact55, fact57, fact58, fact59, fact60, fact61, fact63, fact64, fact65, fact66, fact67, fact53, fact68, fact56, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_false fact53) (dec_true fact68) (dec_false fact56) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact70, realises62⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact72, fact74, fact76, fact78, fact80, fact87, fact88, fact89, fact92, fact94, fact95, fact96, fact97, fact98, fact101, fact102, fact104, fact105, fact106, fact90, fact108, fact93, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_true fact101) (dec_false fact102) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_false fact90) (dec_false fact108) (dec_false fact93) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact111, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact112, fact113, fact114, fact115, fact116, fact119, fact121, fact122, fact126, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact118, fact117, fact124, fact136, fact127, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact119) (dec_false fact121) (dec_false fact122) (dec_false fact126) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_true fact135) (dec_true fact118) (dec_true fact117) (dec_false fact124) (dec_false fact136) (dec_false fact127) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact138, realises72⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
