/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))
private noncomputable abbrev sp1 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic91 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact4 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact5 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact6 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact5 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ fact0 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact8 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact9 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact8 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact10 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact43 Shared01.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact11 : CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic113 _ _ _ Shared01.fact43 fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact12 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact44 Shared01.fact44 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic113 _ _ _ Shared01.fact44 fact12 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact14 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic14 _ _ _ fact11 fact13 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact15 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic92 _ _ fact14 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact16 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h31 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h31
  have _h30 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic76 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact17 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact20 : ¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic114 _ _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
  propLogic19 _ _ _ fact3 fact20 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact22 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic91 _ _ fact21 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h47 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h47
  have _h46 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic78 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic79 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact26 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact53 Shared01.fact53 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic113 _ _ _ Shared01.fact53 fact26 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h59 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h59
  have _h58 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic80 _ _ fact27 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact29 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic82 _ _ Shared01.fact68 Shared01.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact30 : T0Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic113 _ _ _ Shared01.fact68 fact29 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact31 : T0Space (sp0) :=
  propLogic92 _ _ fact30 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact32 : ¬(T2Space (sp0)) :=
  have h70 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h70
  have _h69 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact34 : ¬(T1Space (sp0)) :=
  have h75 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h75
  have _h74 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact35 : CompactSpace (sp0) :=
  propLogic79 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact36 : PreconnectedSpace (sp0) :=
  propLogic79 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact37 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have h83 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h83
  have _h82 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic45 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact38 : ¬(DiscreteTopology (sp0)) :=
  have h87 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h87
  have _h86 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  propLogic45 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact39 : ¬(Finite (sp0)) :=
  propLogic91 _ _ fact20 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact40 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
private theorem fact41 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic116 _ _ _ fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact44 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact45 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact46 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h98 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h99 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic87 _ _ _ _ _ fact43 fact45 Shared01.fact55 Shared01.fact64 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact48 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h104 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h105 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic51 _ _ _ _ _ fact43 fact47 Shared01.fact60 Shared01.fact64 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic116 _ _ _ fact40 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact51 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h112 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h113 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic88 _ _ _ _ _ fact43 fact50 Shared01.fact56 Shared01.fact64 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact53 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h118 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h119 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic51 _ _ _ _ _ fact43 fact52 Shared01.fact45 Shared01.fact64 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : ZeroDimensionalSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact55 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact56 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact57 : TotallySeparatedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic22 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact58 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h132 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h133 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ fact58 Shared01.fact48 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact61 : ¬(PreconnectedSpace (sp1)) :=
  have _h139 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h140 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic45 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact62 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact71 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic47 _ _ _ fact61 fact62 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact64 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact65 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h148 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h149 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic67 _ _ _ _ fact43 Shared01.fact64 Shared01.fact62 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h152 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h153 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic68 _ _ _ _ fact43 Shared01.fact64 Shared01.fact67 («conditional_rule.sum-dn-open-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h156 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h157 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic54 _ _ _ _ fact43 Shared01.fact65 Shared01.fact64 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact69 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact70 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h166 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  have _h167 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ fact70 Shared01.fact53 fact58 Shared01.fact48 Shared01.fact59 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact73 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact74 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact75 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact76 : T1Space (sp1) :=
  propLogic55 _ _ _ fact75 Shared01.fact54 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77 : T2Space (sp1) :=
  propLogic55 _ _ _ fact74 Shared01.fact44 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact78 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact79 : CompactSpace (sp1) :=
  propLogic55 _ _ _ fact78 Shared01.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact80 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic55 _ _ _ fact73 Shared01.fact66 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact81 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ Shared01.fact58 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact82 : ¬(Finite (sp1)) :=
  propLogic53 _ _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : T0Space (sp1) :=
  propLogic55 _ _ _ fact56 Shared01.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact84 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact85 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact86 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact87 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic19 _ _ _ fact43 fact40 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact88 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact89 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact90 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact91 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact92 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogic9 _ _ _ fact43 fact91 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact93 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact94 : Countable TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact95 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h216 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  propLogic25 _ _ _ fact43 fact94 (fun _ _ ↦ «conditional_rule.discrete-countable-nonempty-implies-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact96 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic7 _ _ _ fact43 fact91 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
-- 01101100000010000011000: open-extension(three-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact2, fact4, fact6, fact7, fact9, fact15, fact16, fact17, fact18, fact19, fact22, fact23, fact24, fact25, fact28, fact33, fact34, fact32, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact2) (dec_true fact4) (dec_true fact6) (dec_false fact7) (dec_true fact9) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact28) (dec_false fact33) (dec_false fact34) (dec_false fact32) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, fact31, realises36⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact42, fact46, fact48, fact49, fact51, fact53, fact59, fact60, fact63, fact64, fact65, fact66, fact67, fact68, fact71, fact72, fact76, fact77, fact79, fact61, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact42) (dec_true fact46) (dec_true fact48) (dec_false fact49) (dec_true fact51) (dec_true fact53) (dec_false fact59) (dec_false fact60) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact71) (dec_false fact72) (dec_true fact76) (dec_true fact77) (dec_true fact79) (dec_false fact61) (dec_true fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact83, realises37⟩
-- 01101111101101111110111: three-point-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨fact41, fact45, fact47, fact40, fact50, fact52, fact86, fact85, fact84, fact87, fact88, fact90, fact92, fact89, fact93, fact95, fact75, fact74, fact78, fact96, fact73, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false fact41) (dec_true fact45) (dec_true fact47) (dec_false fact40) (dec_true fact50) (dec_true fact52) (dec_true fact86) (dec_true fact85) (dec_true fact84) (dec_false fact87) (dec_true fact88) (dec_true fact90) (dec_false fact92) (dec_true fact89) (dec_true fact93) (dec_true fact95) (dec_true fact75) (dec_true fact74) (dec_true fact78) (dec_false fact96) (dec_true fact73) (dec_true fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, fact56, realises39⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
