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
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic45 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic36 _ _ fact0 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic45 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic36 _ _ fact2 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic45 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic36 _ _ fact4 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic45 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic36 _ _ fact6 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic45 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic36 _ _ fact8 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ Shared00.fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact11 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
private theorem fact12 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h27 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  have h29 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h29
  have _h28 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h29
    exact (inferInstance))
  propLogic78 _ _ _ _ _ fact10 Shared02.fact28 fact12 Shared02.fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact14 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h34 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h34
  have _h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic79 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact16 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact19 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact20 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic22 _ _ _ fact19 Shared00.fact14 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h48 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  have h50 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h50
  have _h49 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h50
    exact (inferInstance))
  propLogic80 _ _ _ _ fact10 Shared02.fact28 fact20 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact22 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic36 _ _ fact21 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h55 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h55
  have _h54 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic81 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic82 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h63 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h63
  have _h62 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic52 _ _ _ Shared01.fact76 Shared02.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact28 : T0Space (sp0) :=
  propLogic31 _ _ fact27 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(T2Space (sp0)) :=
  have h72 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h72
  have _h71 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact30 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact31 : ¬(T1Space (sp0)) :=
  have h77 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h77
  have _h76 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact32 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic49 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact33 : ¬(CompactSpace (sp0)) :=
  propLogic36 _ _ fact32 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact34 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic82 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact35 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact36 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact37 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h92 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h92
  have _h91 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact38 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact39 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic49 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact40 : ¬(Finite (sp0)) :=
  propLogic36 _ _ fact39 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact41 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic36 _ _ fact0 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact42 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic36 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact43 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic36 _ _ fact4 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact44 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic36 _ _ fact6 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact45 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic36 _ _ fact8 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact46 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h113 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h113
  have _h112 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic79 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic36 _ _ fact21 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact52 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have h125 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h125
  have _h124 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic81 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic82 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact55 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic52 _ _ _ Shared01.fact72 Shared02.fact21 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h135 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h135
  have _h134 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic83 _ _ fact55 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact57 : T0Space (sp1) :=
  propLogic31 _ _ fact27 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact58 : ¬(T2Space (sp1)) :=
  have h142 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h142
  have _h141 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact60 : ¬(T1Space (sp1)) :=
  have h147 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h147
  have _h146 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact61 : CompactSpace (sp1) :=
  propLogic82 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact62 : PreconnectedSpace (sp1) :=
  propLogic82 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact63 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have h155 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h155
  have _h154 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact64 : ¬(DiscreteTopology (sp1)) :=
  have h159 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.OpenRigidDendrite := h159
  have _h158 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  propLogic48 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact65 : ¬(Finite (sp1)) :=
  propLogic36 _ _ fact39 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic84 _ _ Shared00.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact67 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic84 _ _ Shared00.fact39 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact68 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic84 _ _ Shared00.fact35 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact69 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic84 _ _ Shared00.fact23 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact70 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic84 _ _ Shared00.fact22 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact71 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact44 Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact72 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact46 Shared00.fact46 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact73 : T2Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact52 Shared00.fact52 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact74 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic41 _ _ _ _ fact71 fact72 fact73 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact75 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact76 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact77 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact78 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h187 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h188 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact79 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ Shared00.fact56 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic50 _ _ _ fact78 fact79 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact81 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ Shared00.fact48 Shared00.fact48 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact82 : T0Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact54 Shared00.fact54 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
private theorem fact83 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ Shared00.fact36 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact84 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic15 _ _ _ _ fact81 fact82 fact83 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℝ ⊕ ℝ)))
private theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ Shared00.fact40 Shared00.fact40 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact86 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic85 _ _ Shared00.fact49 Shared00.fact49 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic86 _ _ Shared00.fact42 Shared00.fact42 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact88 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact89 : T1Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact53 Shared00.fact53 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact90 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ Shared00.fact25 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact91 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact47 Shared00.fact47 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact92 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic24 _ _ Shared00.fact38 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact93 : TopologyByExample.RigidSpace (sp2) :=
  have _h216 : Nonempty Unit := inferInstance
  have _h217 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact55 fact10 Shared01.fact29 fact11 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic25 _ _ _ _ fact10 Shared01.fact75 Shared00.fact7 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact95 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h222 : Nonempty Unit := inferInstance
  have _h223 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic88 _ _ _ _ _ Shared01.fact36 Shared01.fact40 fact19 fact94 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact96 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact97 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h228 : Nonempty Unit := inferInstance
  have _h229 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic54 _ _ _ _ _ Shared01.fact36 Shared01.fact38 fact96 fact94 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact98 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact99 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h234 : Nonempty Unit := inferInstance
  have _h235 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic54 _ _ _ _ _ Shared01.fact36 Shared01.fact30 fact98 fact94 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact100 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact101 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h240 : Nonempty Unit := inferInstance
  have _h241 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic89 _ _ _ _ _ Shared01.fact36 Shared01.fact54 fact100 fact94 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact102 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h244 : Nonempty Unit := inferInstance
  have _h245 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic54 _ _ _ _ _ Shared01.fact36 Shared01.fact34 fact12 fact94 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h248 : Nonempty Unit := inferInstance
  have _h249 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic55 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact55 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact105 : ¬(PreconnectedSpace (sp2)) :=
  have _h255 : Nonempty Unit := inferInstance
  have _h256 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic48 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic56 _ _ _ Shared00.fact19 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ fact105 fact106 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact108 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact109 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h264 : Nonempty Unit := inferInstance
  have _h265 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic70 _ _ _ _ Shared01.fact36 fact94 fact20 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact110 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ _ fact11 Shared00.fact7 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact111 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h270 : Nonempty Unit := inferInstance
  have _h271 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic71 _ _ _ _ Shared01.fact36 fact94 fact110 («conditional_rule.sum-dn-open-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact112 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h274 : Nonempty Unit := inferInstance
  have _h275 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic57 _ _ _ _ Shared01.fact36 Shared01.fact42 fact94 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact113 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic90 _ _ _ _ _ fact11 Shared01.fact75 Shared01.fact72 Shared00.fact7 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact115 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h282 : Nonempty Unit := inferInstance
  have _h283 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact48 Shared01.fact72 Shared01.fact55 fact10 fact114 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact117 : T1Space (sp2) :=
  propLogic58 _ _ _ Shared01.fact52 Shared01.fact75 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact118 : T2Space (sp2) :=
  propLogic58 _ _ _ Shared01.fact53 Shared01.fact74 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact119 : ¬(CompactSpace (sp2)) :=
  propLogic56 _ _ _ Shared00.fact0 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact120 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic58 _ _ _ Shared01.fact43 Shared01.fact69 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact121 : ¬(DiscreteTopology (sp2)) :=
  propLogic56 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact122 : ¬(Finite (sp2)) :=
  propLogic56 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact123 : T0Space (sp2) :=
  propLogic58 _ _ _ Shared01.fact50 Shared01.fact76 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact14, fact15, fact16, fact17, fact18, fact22, fact23, fact24, fact25, fact26, fact30, fact31, fact29, fact33, fact35, fact36, fact38, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact30) (dec_false fact31) (dec_false fact29) (dec_false fact33) (dec_true fact35) (dec_false fact36) (dec_false fact38) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact28, realises7⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact56, fact59, fact60, fact58, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact56) (dec_false fact59) (dec_false fact60) (dec_false fact58) (dec_true fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact57, realises8⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact66, fact67, fact68, fact69, fact70, fact74, fact77, fact76, fact80, fact84, fact85, fact86, fact87, fact81, fact88, fact75, fact89, fact73, fact90, fact78, fact91, fact83, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact74) (dec_true fact77) (dec_true fact76) (dec_false fact80) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_true fact81) (dec_true fact88) (dec_true fact75) (dec_true fact89) (dec_true fact73) (dec_false fact90) (dec_false fact78) (dec_true fact91) (dec_false fact83) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact82, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact93, fact95, fact97, fact99, fact101, fact102, fact103, fact104, fact107, fact108, fact109, fact111, fact112, fact113, fact115, fact116, fact117, fact118, fact119, fact105, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact93) (dec_true fact95) (dec_true fact97) (dec_true fact99) (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact105) (dec_true fact120) (dec_false fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact123, realises50⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
