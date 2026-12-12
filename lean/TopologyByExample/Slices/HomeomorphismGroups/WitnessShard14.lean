/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
  propLogic99 _ _ _ Shared01.fact92 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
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
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic99 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic66 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic99 _ _ _ Shared01.fact84 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic58 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact16 : ¬(Countable (sp2)) :=
  propLogic99 _ _ _ Shared01.fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic29 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact20 : SecondCountableTopology (sp2) :=
  propLogic132 _ _ _ Shared02.fact121 Shared02.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic48 _ _ _ fact20 fact6 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact23 : T1Space (sp2) :=
  propLogic132 _ _ _ Shared02.fact129 Shared02.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact24 : T2Space (sp2) :=
  propLogic132 _ _ _ Shared02.fact128 Shared02.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact25 : CompactSpace (sp2) :=
  propLogic132 _ _ _ Shared02.fact116 Shared02.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic132 _ _ _ Shared02.fact119 Shared02.fact120 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic99 _ _ _ Shared01.fact86 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact28 : T0Space (sp2) :=
  propLogic132 _ _ _ Shared02.fact126 Shared02.fact127 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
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
  propLogic102 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact37 : T0Space (sp0) :=
  propLogic21 _ _ fact28 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact38 : ¬(T1Space (sp0)) :=
  have _h75 : Nonempty (sp2) := condition35
  propLogic64 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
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
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact46 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic132 _ _ _ Shared02.fact123 Shared02.fact124 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h94 : Nonempty (sp2) := condition35
  propLogic134 _ _ fact46 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact48 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h98 : Nonempty (sp2) := condition35
  propLogic64 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact48 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact50 : ¬(T2Space (sp0)) :=
  have _h102 : Nonempty (sp2) := condition35
  propLogic64 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact51 : CompactSpace (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact52 : PreconnectedSpace (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact53 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h109 : Nonempty (sp2) := condition35
  propLogic64 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact54 : ¬(DiscreteTopology (sp0)) :=
  have _h112 : Nonempty (sp2) := condition35
  propLogic64 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact55 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact27 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact56 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic71 _ _ _ Shared02.fact97 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h119 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h119
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h120 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h121 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic127 _ _ _ _ _ Shared02.fact88 Shared02.fact91 Shared01.fact82 Shared01.fact89 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h124 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h125 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic82 _ _ _ _ _ Shared02.fact88 Shared02.fact92 Shared01.fact83 Shared01.fact89 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic71 _ _ _ Shared02.fact85 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h130 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h131 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic128 _ _ _ _ _ Shared02.fact88 Shared02.fact102 Shared01.fact94 Shared01.fact89 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h134 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h135 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic82 _ _ _ _ _ Shared02.fact88 Shared02.fact89 Shared01.fact72 Shared01.fact89 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nontrivial TopologyByExample.RigidDendrite := by
  have h139 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h139
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h138 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h140 : Nontrivial TopologyByExample.RigidDendrite := condition63
  propLogic74 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact103 Shared01.fact75 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact66 : ¬(PreconnectedSpace (sp3)) :=
  have _h146 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h147 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic75 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic66 _ _ _ fact66 fact67 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact69 : ¬(DiscreteTopology (sp3)) :=
  propLogic75 _ _ _ Shared01.fact84 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact70 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic58 _ _ _ fact66 fact69 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact71 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h157 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h158 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic116 _ _ _ _ Shared02.fact88 Shared01.fact89 Shared01.fact87 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact72 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic75 _ _ _ Shared01.fact92 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact73 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h163 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h164 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic83 _ _ _ _ Shared02.fact88 Shared01.fact90 Shared01.fact89 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact74 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact75 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared02.fact93 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact76 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h171 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h172 : Nontrivial TopologyByExample.RigidDendrite := condition63
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ fact75 Shared02.fact123 Shared02.fact103 Shared01.fact75 Shared01.fact81 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact78 : T1Space (sp3) :=
  propLogic73 _ _ _ Shared02.fact101 Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact79 : T2Space (sp3) :=
  propLogic73 _ _ _ Shared02.fact100 Shared02.fact128 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact80 : CompactSpace (sp3) :=
  propLogic73 _ _ _ Shared02.fact87 Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact81 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic73 _ _ _ Shared02.fact96 Shared02.fact119 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact82 : ¬(Finite (sp3)) :=
  propLogic75 _ _ _ Shared01.fact86 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : T0Space (sp3) :=
  propLogic73 _ _ _ Shared02.fact99 Shared02.fact126 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp4)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (sp4) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp4)))
private theorem fact87 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact88 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp4)))
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp4)))
private theorem fact90 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic136 _ _ Shared03.fact75 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp4)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h202 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h202
private theorem fact94 : ¬(PreconnectedSpace (sp4)) :=
  have _h203 : Nonempty TopologyByExample.OpenRigidDendrite := condition93
  have _h204 : Nonempty TopologyByExample.OpenRigidDendrite := condition93
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact95 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic136 _ _ Shared03.fact80 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact96 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic66 _ _ _ fact94 fact95 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact97 : ¬(DiscreteTopology (sp4)) :=
  propLogic136 _ _ Shared03.fact72 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact98 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic58 _ _ _ fact94 fact97 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact99 : ¬(Countable (sp4)) :=
  propLogic136 _ _ Shared03.fact61 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact100 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  propLogic29 _ _ _ fact86 fact99 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp4)))
private theorem fact101 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact102 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact108 fact90 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4)))
private theorem fact104 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic8 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact105 : ¬(CompactSpace (sp4)) :=
  propLogic136 _ _ Shared03.fact53 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : ¬(Finite (sp4)) :=
  propLogic136 _ _ Shared03.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ fact84 («conditional_rule.closed-extension-rigid» (X := (sp4)))
private theorem fact108 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact85 («conditional_rule.closed-extension-finite-homeo» (X := (sp4)))
private theorem fact109 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact86 («conditional_rule.closed-extension-countable-homeo» (X := (sp4)))
private theorem fact110 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact87 («conditional_rule.closed-extension-abelian-homeo» (X := (sp4)))
private theorem fact111 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic21 _ _ fact88 («conditional_rule.closed-extension-torsion-homeo» (X := (sp4)))
private theorem fact112 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic21 _ _ fact89 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp4) := by
  have h241 : Nonempty TopologyByExample.OpenRigidDendrite := condition93
  let : Nonempty TopologyByExample.OpenRigidDendrite := h241
  have h240 : Nonempty (sp4) := inferInstance
  exact h240
private theorem fact114 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h242 : Nonempty (sp4) := condition113
  propLogic102 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp4)))
private theorem fact115 : T0Space (sp1) :=
  propLogic21 _ _ Shared02.fact111 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact116 : ¬(T1Space (sp1)) :=
  have _h248 : Nonempty (sp4) := condition113
  propLogic64 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact118 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact119 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact120 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic108 _ _ fact100 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp4)))
private theorem fact121 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h258 : Nonempty (sp4) := condition113
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp4)))
private theorem fact122 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic104 _ («conditional_rule.closed-extension-hfpp» (X := (sp4)))
private theorem fact123 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h265 : Nonempty (sp4) := condition113
  propLogic64 _ («conditional_rule.closed-extension-not-cdh» (X := (sp4)))
private theorem fact125 : ¬(T2Space (sp1)) :=
  have _h269 : Nonempty (sp4) := condition113
  propLogic64 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact126 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic16 _ _ _ fact115 fact125 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact127 : ¬(CompactSpace (sp1)) :=
  propLogic108 _ _ fact105 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact128 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic104 _ («conditional_rule.closed-extension-path-connected» (X := (sp4)))
private theorem fact129 : PreconnectedSpace (sp1) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact130 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic8 _ _ fact125 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact131 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h282 : Nonempty (sp4) := condition113
  propLogic64 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact132 : ¬(DiscreteTopology (sp1)) :=
  propLogic8 _ _ fact131 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact133 : ¬(Finite (sp1)) :=
  propLogic108 _ _ fact106 («conditional_rule.closed-extension-finite» (X := (sp4)))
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
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact29, fact30, fact31, fact32, fact33, fact34, fact36, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact47, fact49, fact38, fact50, fact51, fact52, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_false fact36) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact38) (dec_false fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, fact37, realises36⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact56, fact58, fact59, fact60, fact61, fact62, fact64, fact65, fact68, fact70, fact71, fact72, fact73, fact74, fact76, fact77, fact78, fact79, fact80, fact66, fact81, fact69, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact56) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_false fact64) (dec_false fact65) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_false fact66) (dec_true fact81) (dec_false fact69) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact83, realises37⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact84, fact85, fact86, fact87, fact88, fact89, fact91, fact92, fact96, fact98, fact100, fact90, fact101, fact102, fact103, fact104, Shared02.fact114, Shared02.fact115, fact105, fact94, Shared02.fact106, fact97, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_false fact91) (dec_false fact92) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact90) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true Shared02.fact114) (dec_true Shared02.fact115) (dec_false fact105) (dec_false fact94) (dec_true Shared02.fact106) (dec_false fact97) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared02.fact111, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact107, fact108, fact109, fact110, fact111, fact112, fact114, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact126, fact116, fact125, fact127, fact129, fact130, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111) (dec_true fact112) (dec_false fact114) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact116) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact115, realises42⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
