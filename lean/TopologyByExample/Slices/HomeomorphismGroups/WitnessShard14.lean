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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
private theorem fact0 : ¬(Countable (sp1)) :=
  propLogic21 _ _ _ Shared03.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic104 _ _ _ Shared02.fact32 fact0 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp1)))
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact3 : ¬(PreconnectedSpace (sp1)) :=
  have _h9 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have h11 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h11
  have _h10 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact4 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact69 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic50 _ _ _ fact3 fact4 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact6 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact7 : T1Space (sp1) :=
  propLogic23 _ _ _ Shared03.fact54 Shared02.fact61 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact8 : ¬(DiscreteTopology (sp1)) :=
  propLogic21 _ _ _ Shared03.fact57 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact9 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic29 _ _ _ _ Shared02.fact30 fact7 fact8 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp1)))
private theorem fact10 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact11 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact12 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic28 _ _ _ _ _ Shared02.fact44 fact7 Shared02.fact48 fact8 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp1)))
private theorem fact13 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact14 : T2Space (sp1) :=
  propLogic23 _ _ _ Shared03.fact44 Shared02.fact62 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : CompactSpace (sp1) :=
  propLogic23 _ _ _ Shared03.fact43 Shared02.fact51 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact16 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic23 _ _ _ Shared03.fact65 Shared02.fact59 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact18 : TopologyByExample.FiniteHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact19 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp3)))
private theorem fact20 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact21 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp3)))
private theorem fact22 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact23 : ¬(Countable (sp3)) :=
  propLogic24 _ _ Shared00.fact9 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic104 _ _ _ fact19 fact23 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp3)))
private theorem fact25 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact24 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact26 : ¬(PreconnectedSpace (sp3)) :=
  have _h50 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  have _h51 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact27 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic24 _ _ Shared00.fact19 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact28 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic50 _ _ _ fact26 fact27 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact29 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact30 : ¬(Finite (sp3)) :=
  propLogic24 _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact31 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic22 _ _ _ fact18 fact30 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp3)))
private theorem fact32 : ¬(DiscreteTopology (sp3)) :=
  propLogic24 _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic29 _ _ _ _ fact18 Shared01.fact78 fact32 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp3)))
private theorem fact34 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact35 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic76 _ _ _ _ fact20 Shared01.fact77 fact32 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic28 _ _ _ _ _ Shared01.fact73 Shared01.fact78 fact21 fact32 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp3)))
private theorem fact37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact38 : ¬(CompactSpace (sp3)) :=
  propLogic24 _ _ Shared00.fact0 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic92 _ _ fact17 («conditional_rule.closed-extension-rigid» (X := (sp3)))
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic93 _ _ fact18 («conditional_rule.closed-extension-finite-homeo» (X := (sp3)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic93 _ _ fact19 («conditional_rule.closed-extension-countable-homeo» (X := (sp3)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic93 _ _ fact20 («conditional_rule.closed-extension-abelian-homeo» (X := (sp3)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic93 _ _ fact21 («conditional_rule.closed-extension-torsion-homeo» (X := (sp3)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic93 _ _ fact22 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp3)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h88 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h88
  have _h87 : Nonempty (sp3) := inferInstance
  propLogic79 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact47 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact49 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic92 _ _ fact31 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp3)))
private theorem fact50 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h100 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h100
  have _h99 : Nonempty (sp3) := inferInstance
  propLogic81 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact51 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic82 _ («conditional_rule.closed-extension-hfpp» (X := (sp3)))
private theorem fact52 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h108 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h108
  have _h107 : Nonempty (sp3) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-cdh» (X := (sp3)))
private theorem fact54 : T0Space (sp0) :=
  propLogic93 _ _ Shared01.fact77 («conditional_rule.closed-extension-t0» (X := (sp3)))
private theorem fact55 : ¬(T2Space (sp0)) :=
  have h115 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h115
  have _h114 : Nonempty (sp3) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-t2» (X := (sp3)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact57 : ¬(T1Space (sp0)) :=
  have h120 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h120
  have _h119 : Nonempty (sp3) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-t1» (X := (sp3)))
private theorem fact58 : ¬(CompactSpace (sp0)) :=
  propLogic92 _ _ fact38 («conditional_rule.closed-extension-compact» (X := (sp3)))
private theorem fact59 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic82 _ («conditional_rule.closed-extension-path-connected» (X := (sp3)))
private theorem fact60 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact61 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h133 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h133
  have _h132 : Nonempty (sp3) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact63 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact64 : ¬(Finite (sp0)) :=
  propLogic92 _ _ fact30 («conditional_rule.closed-extension-finite» (X := (sp3)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic92 _ _ Shared02.fact60 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact66 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic93 _ _ Shared02.fact52 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact67 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic93 _ _ Shared02.fact54 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact68 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic93 _ _ Shared02.fact49 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact69 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic93 _ _ Shared02.fact63 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact70 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic93 _ _ Shared02.fact53 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h152 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h152
  have _h151 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic79 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact72 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact73 : T0Space (sp2) :=
  propLogic93 _ _ Shared02.fact46 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact74 : ¬(DiscreteTopology (sp2)) :=
  have h161 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h161
  have _h160 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic76 _ _ _ _ fact68 fact73 fact74 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact77 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic92 _ _ Shared02.fact56 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have h170 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h170
  have _h169 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic81 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact79 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic82 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact81 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have h178 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h178
  have _h177 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic83 _ _ Shared02.fact43 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact82 : ¬(T2Space (sp2)) :=
  have h183 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h183
  have _h182 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ _ fact73 fact82 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact84 : ¬(T1Space (sp2)) :=
  have h188 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h188
  have _h187 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact85 : CompactSpace (sp2) :=
  propLogic82 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact86 : PreconnectedSpace (sp2) :=
  propLogic82 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact87 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have h196 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h196
  have _h195 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(Finite (sp2)) :=
  propLogic92 _ _ Shared02.fact55 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
-- 01101100000000001110100: three-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨Shared02.fact41, Shared02.fact30, Shared02.fact32, Shared02.fact29, Shared02.fact48, Shared02.fact31, fact1, fact2, fact5, fact6, Shared02.fact40, fact9, fact10, fact11, fact12, fact13, fact7, fact14, fact15, fact3, fact16, fact8, Shared02.fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  Core.mk_realises 1507382 (dec_false Shared02.fact41) (dec_true Shared02.fact30) (dec_true Shared02.fact32) (dec_false Shared02.fact29) (dec_true Shared02.fact48) (dec_true Shared02.fact31) (dec_false fact1) (dec_false fact2) (dec_false fact5) (dec_false fact6) (dec_false Shared02.fact40) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact7) (dec_true fact14) (dec_true fact15) (dec_false fact3) (dec_true fact16) (dec_false fact8) (dec_false Shared02.fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, Shared02.fact47, realises34⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact17, fact18, fact19, fact20, fact21, fact22, fact24, fact25, fact28, fact29, fact31, fact33, fact34, fact35, fact36, fact37, Shared01.fact78, Shared01.fact79, fact38, fact26, Shared01.fact70, fact32, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_true fact22) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true Shared01.fact78) (dec_true Shared01.fact79) (dec_false fact38) (dec_false fact26) (dec_true Shared01.fact70) (dec_false fact32) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared01.fact77, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact56, fact57, fact55, fact58, fact60, fact61, fact63, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact56) (dec_false fact57) (dec_false fact55) (dec_false fact58) (dec_true fact60) (dec_false fact61) (dec_false fact63) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact54, realises42⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact83, fact84, fact82, fact85, fact86, fact87, fact74, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact82) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact74) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact73, realises43⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
