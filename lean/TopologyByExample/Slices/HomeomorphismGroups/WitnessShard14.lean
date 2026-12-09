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
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp1 := TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3 := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp1)))
private theorem fact2 : TopologyByExample.FiniteHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact3 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp1)))
private theorem fact4 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact5 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact42 Shared01.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6 : CompactSpace (sp1) :=
  propLogic113 _ _ _ Shared01.fact42 fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact7 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact43 Shared01.fact43 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact8 : T2Space (sp1) :=
  propLogic113 _ _ _ Shared01.fact43 fact7 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact9 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic12 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact10 : ¬(Finite (sp1)) :=
  propLogic114 _ _ _ Shared01.fact59 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic103 _ _ _ fact2 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (sp1)))
private theorem fact12 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact13 : ¬(PreconnectedSpace (sp1)) :=
  have _h25 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h27 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h27
  have _h26 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic44 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic114 _ _ _ Shared01.fact69 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic46 _ _ _ fact13 fact14 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic16 _ _ _ fact2 fact10 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp1)))
private theorem fact18 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact50 Shared01.fact50 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact19 : T1Space (sp1) :=
  propLogic113 _ _ _ Shared01.fact50 fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(DiscreteTopology (sp1)) :=
  propLogic114 _ _ _ Shared01.fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic115 _ _ _ _ fact2 fact19 fact20 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp1)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact24 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact49 Shared01.fact49 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact25 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic113 _ _ _ Shared01.fact49 fact24 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic14 _ _ _ _ _ fact25 fact19 fact4 fact20 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp1)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact28 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact64 Shared01.fact64 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact29 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic113 _ _ _ Shared01.fact64 fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact30 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact66 Shared01.fact66 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : T0Space (sp1) :=
  propLogic113 _ _ _ Shared01.fact66 fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact33 : TopologyByExample.FiniteHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact34 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp3)))
private theorem fact35 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact36 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp3)))
private theorem fact37 : T1Space (sp3) :=
  propLogic82 _ _ Shared00.fact14 Shared00.fact14 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic23 _ _ _ fact37 fact33 (fun _ _ ↦ «conditional_rule.t1-finite-homeo-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact39 : ¬(Finite (sp3)) :=
  propLogic83 _ _ Shared00.fact5 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic103 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (sp3)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact42 : ¬(PreconnectedSpace (sp3)) :=
  have _h78 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  have _h79 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic44 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact43 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic83 _ _ Shared00.fact18 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic46 _ _ _ fact42 fact43 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact45 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic16 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp3)))
private theorem fact47 : ¬(DiscreteTopology (sp3)) :=
  propLogic83 _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic115 _ _ _ _ fact33 fact37 fact47 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp3)))
private theorem fact49 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact50 : T0Space (sp3) :=
  propLogic82 _ _ Shared00.fact15 Shared00.fact15 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact51 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic73 _ _ _ _ fact35 fact50 fact47 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic82 _ _ Shared00.fact11 Shared00.fact11 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic14 _ _ _ _ _ fact52 fact37 fact36 fact47 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp3)))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact55 : T2Space (sp3) :=
  propLogic82 _ _ Shared00.fact13 Shared00.fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ Shared00.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact57 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic82 _ _ Shared00.fact8 Shared00.fact8 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic91 _ _ fact32 («conditional_rule.closed-extension-rigid» (X := (sp3)))
private theorem fact59 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact33 («conditional_rule.closed-extension-finite-homeo» (X := (sp3)))
private theorem fact60 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact34 («conditional_rule.closed-extension-countable-homeo» (X := (sp3)))
private theorem fact61 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact35 («conditional_rule.closed-extension-abelian-homeo» (X := (sp3)))
private theorem fact62 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact36 («conditional_rule.closed-extension-torsion-homeo» (X := (sp3)))
private theorem fact63 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic92 _ _ fact38 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp3)))
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h122 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h122
  have _h121 : Nonempty (sp3) := inferInstance
  propLogic76 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic91 _ _ fact46 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp3)))
private theorem fact69 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h134 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h134
  have _h133 : Nonempty (sp3) := inferInstance
  propLogic78 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact70 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic79 _ («conditional_rule.closed-extension-hfpp» (X := (sp3)))
private theorem fact71 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h142 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h142
  have _h141 : Nonempty (sp3) := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-cdh» (X := (sp3)))
private theorem fact73 : T0Space (sp0) :=
  propLogic92 _ _ fact50 («conditional_rule.closed-extension-t0» (X := (sp3)))
private theorem fact74 : ¬(T2Space (sp0)) :=
  have h149 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h149
  have _h148 : Nonempty (sp3) := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp3)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact76 : ¬(R0Space (sp0)) :=
  have h155 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h155
  have _h154 : Nonempty (sp3) := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-r0» (X := (sp3)))
private theorem fact77 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp0)))
private theorem fact78 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ fact56 («conditional_rule.closed-extension-compact» (X := (sp3)))
private theorem fact79 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic79 _ («conditional_rule.closed-extension-path-connected» (X := (sp3)))
private theorem fact80 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact82 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h169 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h169
  have _h168 : Nonempty (sp3) := inferInstance
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact83 : ¬(DiscreteTopology (sp0)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact84 : ¬(Finite (sp0)) :=
  propLogic91 _ _ fact39 («conditional_rule.closed-extension-finite» (X := (sp3)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact86 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic91 _ _ fact85 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact87 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact88 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic92 _ _ fact87 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact89 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact90 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic92 _ _ fact89 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact91 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact92 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic92 _ _ fact91 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact93 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact94 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic92 _ _ fact93 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact95 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact96 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic92 _ _ fact95 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h194 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h194
  have _h193 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic76 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact99 : T0Space (sp2) :=
  propLogic92 _ _ fact30 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact100 : ¬(DiscreteTopology (sp2)) :=
  have h203 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h203
  have _h202 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic73 _ _ _ _ fact92 fact99 fact100 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact103 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic83 _ _ Shared01.fact59 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic16 _ _ _ fact87 fact103 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic91 _ _ fact104 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have h216 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h216
  have _h215 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic78 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact107 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic79 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact109 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have h224 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h224
  have _h223 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic80 _ _ fact24 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact110 : ¬(T2Space (sp2)) :=
  have h229 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h229
  have _h228 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ _ fact99 fact110 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact112 : ¬(T1Space (sp2)) :=
  have h234 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h234
  have _h233 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact113 : CompactSpace (sp2) :=
  propLogic79 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact114 : PreconnectedSpace (sp2) :=
  propLogic79 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have h242 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h242
  have _h241 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic44 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact116 : ¬(Finite (sp2)) :=
  propLogic91 _ _ fact103 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
-- 01101100000000001110100: three-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact1, fact2, fact3, fact0, fact4, fact9, fact11, fact12, fact15, fact16, fact17, fact21, fact22, fact23, fact26, fact27, fact19, fact8, fact6, fact13, fact29, fact20, fact10⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  Core.mk_realises 1507382 (dec_false fact1) (dec_true fact2) (dec_true fact3) (dec_false fact0) (dec_true fact4) (dec_true fact9) (dec_false fact11) (dec_false fact12) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_false fact27) (dec_true fact19) (dec_true fact8) (dec_true fact6) (dec_false fact13) (dec_true fact29) (dec_false fact20) (dec_false fact10)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact31, realises34⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact32, fact33, fact34, fact35, fact36, fact38, fact40, fact41, fact44, fact45, fact46, fact48, fact49, fact51, fact53, fact54, fact37, fact55, fact56, fact42, fact57, fact47, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_true fact38) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact54) (dec_true fact37) (dec_true fact55) (dec_false fact56) (dec_false fact42) (dec_true fact57) (dec_false fact47) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, fact50, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact75, fact77, fact74, fact78, fact80, fact81, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact77) (dec_false fact74) (dec_false fact78) (dec_true fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact73, realises42⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact86, fact88, fact90, fact92, fact94, fact96, fact97, fact98, fact101, fact102, fact105, fact106, fact107, fact108, fact109, fact111, fact112, fact110, fact113, fact114, fact115, fact100, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact86) (dec_true fact88) (dec_true fact90) (dec_true fact92) (dec_true fact94) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact110) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact100) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact99, realises43⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
