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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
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
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp4 := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact2 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact3 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact4 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact6 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact95 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact8 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic8 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty TopologyByExample.RigidDendrite := by
  have h17 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := by
  have h20 : Nonempty TopologyByExample.RigidDendrite := condition9
  let : Nonempty TopologyByExample.RigidDendrite := h20
  have h19 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  exact h19
private theorem fact11 : ¬(PreconnectedSpace (sp2)) :=
  have _h18 : Nonempty TopologyByExample.RigidDendrite := condition9
  have _h21 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := condition10
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact99 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic63 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic96 _ _ _ Shared01.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic51 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact16 : ¬(Countable (sp2)) :=
  propLogic96 _ _ _ Shared01.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic36 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact20 : SecondCountableTopology (sp2) :=
  propLogic129 _ _ _ Shared01.fact79 Shared00.fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic99 _ _ _ fact20 fact6 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact23 : T1Space (sp2) :=
  propLogic129 _ _ _ Shared01.fact88 Shared00.fact144 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact24 : T2Space (sp2) :=
  propLogic129 _ _ _ Shared01.fact74 Shared00.fact145 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact25 : CompactSpace (sp2) :=
  propLogic129 _ _ _ Shared01.fact73 Shared00.fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic129 _ _ _ Shared01.fact94 Shared00.fact134 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic96 _ _ _ Shared01.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact28 : T0Space (sp2) :=
  propLogic129 _ _ _ Shared01.fact96 Shared00.fact141 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic21 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic21 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact0 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic21 _ _ fact4 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic21 _ _ fact5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35 : Nonempty (sp2) := by
  have h68 : Nonempty TopologyByExample.RigidDendrite := condition9
  let : Nonempty TopologyByExample.RigidDendrite := h68
  have h67 : Nonempty (sp2) := inferInstance
  exact h67
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h69 : Nonempty (sp2) := condition35
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact37 : T0Space (sp0) :=
  propLogic21 _ _ fact28 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact38 : ¬(T1Space (sp0)) :=
  have _h75 : Nonempty (sp2) := condition35
  propLogic61 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic108 _ _ fact17 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h85 : Nonempty (sp2) := condition35
  propLogic101 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact46 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic129 _ _ _ Shared01.fact83 Shared00.fact138 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h94 : Nonempty (sp2) := condition35
  propLogic131 _ _ fact46 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact48 : ¬(T2Space (sp0)) :=
  have _h98 : Nonempty (sp2) := condition35
  propLogic61 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact50 : CompactSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact51 : PreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h106 : Nonempty (sp2) := condition35
  propLogic61 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact53 : ¬(DiscreteTopology (sp0)) :=
  have _h109 : Nonempty (sp2) := condition35
  propLogic61 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact54 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact27 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic69 _ _ _ Shared02.fact95 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h116 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h116
private theorem fact57 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h117 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h118 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic124 _ _ _ _ _ Shared02.fact86 Shared02.fact89 Shared01.fact85 Shared01.fact92 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact58 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h121 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h122 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic80 _ _ _ _ _ Shared02.fact86 Shared02.fact90 Shared01.fact86 Shared01.fact92 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic69 _ _ _ Shared02.fact83 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h127 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h128 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic125 _ _ _ _ _ Shared02.fact86 Shared02.fact100 Shared01.fact97 Shared01.fact92 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h131 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h132 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic80 _ _ _ _ _ Shared02.fact86 Shared02.fact87 Shared01.fact75 Shared01.fact92 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nontrivial TopologyByExample.RigidDendrite := by
  have h136 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h136
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h135 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h137 : Nontrivial TopologyByExample.RigidDendrite := condition62
  propLogic72 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact101 Shared01.fact78 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic8 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact65 : ¬(PreconnectedSpace (sp3)) :=
  have _h143 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h144 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact66 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic73 _ _ _ Shared01.fact99 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic63 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact68 : ¬(DiscreteTopology (sp3)) :=
  propLogic73 _ _ _ Shared01.fact87 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic51 _ _ _ fact65 fact68 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h154 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h155 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic112 _ _ _ _ Shared02.fact86 Shared01.fact92 Shared01.fact90 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic73 _ _ _ Shared01.fact95 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h160 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h161 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic81 _ _ _ _ Shared02.fact86 Shared01.fact93 Shared01.fact92 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact74 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared02.fact91 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h168 : Nonempty TopologyByExample.ThreePointDiscrete := condition56
  have _h169 : Nontrivial TopologyByExample.RigidDendrite := condition62
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ fact74 Shared01.fact83 Shared02.fact101 Shared01.fact78 Shared01.fact84 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact77 : T1Space (sp3) :=
  propLogic71 _ _ _ Shared02.fact99 Shared01.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact78 : T2Space (sp3) :=
  propLogic71 _ _ _ Shared02.fact98 Shared01.fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact79 : CompactSpace (sp3) :=
  propLogic71 _ _ _ Shared02.fact85 Shared01.fact73 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact80 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic71 _ _ _ Shared02.fact94 Shared01.fact94 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact81 : ¬(Finite (sp3)) :=
  propLogic73 _ _ _ Shared01.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact82 : T0Space (sp3) :=
  propLogic71 _ _ _ Shared02.fact97 Shared01.fact96 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (sp4)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact84 : TopologyByExample.FiniteHomeomorphismGroup (sp4) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact85 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp4)))
private theorem fact86 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact87 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp4)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp4)))
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic133 _ _ Shared03.fact58 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic8 _ _ fact89 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp4)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h199 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h199
private theorem fact93 : ¬(PreconnectedSpace (sp4)) :=
  have _h200 : Nonempty TopologyByExample.OpenRigidDendrite := condition92
  have _h201 : Nonempty TopologyByExample.OpenRigidDendrite := condition92
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic133 _ _ Shared03.fact62 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic63 _ _ _ fact93 fact94 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact96 : ¬(DiscreteTopology (sp4)) :=
  propLogic133 _ _ Shared03.fact54 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic51 _ _ _ fact93 fact96 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact98 : ¬(Countable (sp4)) :=
  propLogic133 _ _ Shared03.fact46 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact99 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  propLogic36 _ _ _ fact85 fact98 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp4)))
private theorem fact100 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact101 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic99 _ _ _ Shared01.fact104 fact89 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact104 : ¬(CompactSpace (sp4)) :=
  propLogic133 _ _ Shared03.fact32 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : ¬(Finite (sp4)) :=
  propLogic133 _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ fact83 («conditional_rule.closed-extension-rigid» (X := (sp4)))
private theorem fact107 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact84 («conditional_rule.closed-extension-finite-homeo» (X := (sp4)))
private theorem fact108 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact85 («conditional_rule.closed-extension-countable-homeo» (X := (sp4)))
private theorem fact109 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact86 («conditional_rule.closed-extension-abelian-homeo» (X := (sp4)))
private theorem fact110 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact87 («conditional_rule.closed-extension-torsion-homeo» (X := (sp4)))
private theorem fact111 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic21 _ _ fact88 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty (sp4) := by
  have h238 : Nonempty TopologyByExample.OpenRigidDendrite := condition92
  let : Nonempty TopologyByExample.OpenRigidDendrite := h238
  have h237 : Nonempty (sp4) := inferInstance
  exact h237
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h239 : Nonempty (sp4) := condition112
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp4)))
private theorem fact114 : T0Space (sp1) :=
  propLogic21 _ _ Shared01.fact107 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact115 : ¬(T1Space (sp1)) :=
  have _h245 : Nonempty (sp4) := condition112
  propLogic61 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact117 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact118 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact119 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic108 _ _ fact99 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp4)))
private theorem fact120 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h255 : Nonempty (sp4) := condition112
  propLogic101 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp4)))
private theorem fact121 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic102 _ («conditional_rule.closed-extension-hfpp» (X := (sp4)))
private theorem fact122 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h262 : Nonempty (sp4) := condition112
  propLogic61 _ («conditional_rule.closed-extension-not-cdh» (X := (sp4)))
private theorem fact124 : ¬(T2Space (sp1)) :=
  have _h266 : Nonempty (sp4) := condition112
  propLogic61 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic16 _ _ _ fact114 fact124 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact126 : ¬(CompactSpace (sp1)) :=
  propLogic108 _ _ fact104 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact127 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic102 _ («conditional_rule.closed-extension-path-connected» (X := (sp4)))
private theorem fact128 : PreconnectedSpace (sp1) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic8 _ _ fact124 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h279 : Nonempty (sp4) := condition112
  propLogic61 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact131 : ¬(DiscreteTopology (sp1)) :=
  propLogic8 _ _ fact130 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact132 : ¬(Finite (sp1)) :=
  propLogic108 _ _ fact105 («conditional_rule.closed-extension-finite» (X := (sp4)))
-- 01101100000000001110100: three-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact1, fact2, fact3, fact0, fact4, fact5, fact7, fact8, fact13, fact15, fact17, fact6, fact18, fact19, fact21, fact22, fact23, fact24, fact25, fact11, fact26, fact14, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  Core.mk_realises 1507382 (dec_false fact1) (dec_true fact2) (dec_true fact3) (dec_false fact0) (dec_true fact4) (dec_true fact5) (dec_false fact7) (dec_false fact8) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact6) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_true fact25) (dec_false fact11) (dec_true fact26) (dec_false fact14) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact28, realises34⟩
-- 01101100000010000011000: open-extension(three-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact29, fact30, fact31, fact32, fact33, fact34, fact36, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact47, fact49, fact38, fact48, fact50, fact51, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_false fact36) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact38) (dec_false fact48) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, fact37, realises36⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact55, fact57, fact58, fact59, fact60, fact61, fact63, fact64, fact67, fact69, fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact78, fact79, fact65, fact80, fact68, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact55) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_true fact79) (dec_false fact65) (dec_true fact80) (dec_false fact68) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact82, realises37⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact90, fact91, fact95, fact97, fact99, fact89, fact100, fact101, fact102, fact103, Shared01.fact110, Shared01.fact111, fact104, fact93, Shared01.fact102, fact96, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_false fact90) (dec_false fact91) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact89) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true Shared01.fact110) (dec_true Shared01.fact111) (dec_false fact104) (dec_false fact93) (dec_true Shared01.fact102) (dec_false fact96) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared01.fact107, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact113, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact125, fact115, fact124, fact126, fact128, fact129, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111) (dec_false fact113) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact115) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact114, realises42⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
