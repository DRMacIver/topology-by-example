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
private noncomputable abbrev sp3 := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact2 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact3 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact4 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact6 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic8 _ _ _ Shared03.fact93 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic12 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact8 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic12 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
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
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic8 _ _ _ Shared03.fact97 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic59 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic8 _ _ _ Shared03.fact85 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic45 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact16 : ¬(Countable (sp2)) :=
  propLogic8 _ _ _ Shared03.fact80 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic33 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact20 : SecondCountableTopology (sp2) :=
  propLogic129 _ _ _ Shared03.fact77 Shared03.fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic99 _ _ _ fact20 fact6 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic12 _ _ fact8 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact23 : T1Space (sp2) :=
  propLogic129 _ _ _ Shared03.fact86 Shared03.fact103 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact24 : T2Space (sp2) :=
  propLogic129 _ _ _ Shared03.fact72 Shared03.fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact25 : CompactSpace (sp2) :=
  propLogic129 _ _ _ Shared03.fact71 Shared03.fact98 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic129 _ _ _ Shared03.fact92 Shared03.fact99 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic8 _ _ _ Shared03.fact87 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact28 : T0Space (sp2) :=
  propLogic129 _ _ _ Shared03.fact94 Shared03.fact102 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic40 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic40 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact0 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic40 _ _ fact4 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic40 _ _ fact5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35 : Nonempty (sp2) := by
  have h68 : Nonempty TopologyByExample.RigidDendrite := condition9
  let : Nonempty TopologyByExample.RigidDendrite := h68
  have h67 : Nonempty (sp2) := inferInstance
  exact h67
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h69 : Nonempty (sp2) := condition35
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact37 : T0Space (sp0) :=
  propLogic40 _ _ fact28 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact38 : ¬(T1Space (sp0)) :=
  have _h75 : Nonempty (sp2) := condition35
  propLogic57 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic108 _ _ fact17 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h85 : Nonempty (sp2) := condition35
  propLogic104 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic105 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact46 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic129 _ _ _ Shared03.fact81 Shared03.fact101 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h94 : Nonempty (sp2) := condition35
  propLogic131 _ _ fact46 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact48 : ¬(T2Space (sp0)) :=
  have _h98 : Nonempty (sp2) := condition35
  propLogic57 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact50 : CompactSpace (sp0) :=
  propLogic105 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact51 : PreconnectedSpace (sp0) :=
  propLogic105 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h106 : Nonempty (sp2) := condition35
  propLogic57 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact53 : ¬(DiscreteTopology (sp0)) :=
  have _h109 : Nonempty (sp2) := condition35
  propLogic57 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact54 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact27 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact56 : TopologyByExample.FiniteHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact57 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp3)))
private theorem fact58 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact59 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp3)))
private theorem fact60 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic133 _ _ Shared02.fact73 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic12 _ _ fact61 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp3)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic12 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition64 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h127 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h127
private theorem fact65 : ¬(PreconnectedSpace (sp3)) :=
  have _h128 : Nonempty TopologyByExample.OpenRigidDendrite := condition64
  have _h129 : Nonempty TopologyByExample.OpenRigidDendrite := condition64
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact66 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic133 _ _ Shared02.fact77 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic59 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact68 : ¬(DiscreteTopology (sp3)) :=
  propLogic133 _ _ Shared02.fact69 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic45 _ _ _ fact65 fact68 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact70 : ¬(Countable (sp3)) :=
  propLogic133 _ _ Shared02.fact61 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact71 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic33 _ _ _ fact57 fact70 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp3)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic99 _ _ _ Shared00.fact103 fact61 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic12 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact76 : ¬(CompactSpace (sp3)) :=
  propLogic133 _ _ Shared02.fact49 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact77 : ¬(Finite (sp3)) :=
  propLogic133 _ _ Shared02.fact70 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact78 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ fact55 («conditional_rule.closed-extension-rigid» (X := (sp3)))
private theorem fact79 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic40 _ _ fact56 («conditional_rule.closed-extension-finite-homeo» (X := (sp3)))
private theorem fact80 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic40 _ _ fact57 («conditional_rule.closed-extension-countable-homeo» (X := (sp3)))
private theorem fact81 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic40 _ _ fact58 («conditional_rule.closed-extension-abelian-homeo» (X := (sp3)))
private theorem fact82 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic40 _ _ fact59 («conditional_rule.closed-extension-torsion-homeo» (X := (sp3)))
private theorem fact83 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic40 _ _ fact60 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty (sp3) := by
  have h166 : Nonempty TopologyByExample.OpenRigidDendrite := condition64
  let : Nonempty TopologyByExample.OpenRigidDendrite := h166
  have h165 : Nonempty (sp3) := inferInstance
  exact h165
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h167 : Nonempty (sp3) := condition84
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact86 : T0Space (sp1) :=
  propLogic40 _ _ Shared00.fact106 («conditional_rule.closed-extension-t0» (X := (sp3)))
private theorem fact87 : ¬(T1Space (sp1)) :=
  have _h173 : Nonempty (sp3) := condition84
  propLogic57 _ («conditional_rule.closed-extension-not-t1» (X := (sp3)))
private theorem fact88 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact89 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact90 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact91 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic108 _ _ fact71 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp3)))
private theorem fact92 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h183 : Nonempty (sp3) := condition84
  propLogic104 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact93 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic105 _ («conditional_rule.closed-extension-hfpp» (X := (sp3)))
private theorem fact94 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h190 : Nonempty (sp3) := condition84
  propLogic57 _ («conditional_rule.closed-extension-not-cdh» (X := (sp3)))
private theorem fact96 : ¬(T2Space (sp1)) :=
  have _h194 : Nonempty (sp3) := condition84
  propLogic57 _ («conditional_rule.closed-extension-not-t2» (X := (sp3)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ _ fact86 fact96 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact98 : ¬(CompactSpace (sp1)) :=
  propLogic108 _ _ fact76 («conditional_rule.closed-extension-compact» (X := (sp3)))
private theorem fact99 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic105 _ («conditional_rule.closed-extension-path-connected» (X := (sp3)))
private theorem fact100 : PreconnectedSpace (sp1) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic12 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact102 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h207 : Nonempty (sp3) := condition84
  propLogic57 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact103 : ¬(DiscreteTopology (sp1)) :=
  propLogic12 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact104 : ¬(Finite (sp1)) :=
  propLogic108 _ _ fact77 («conditional_rule.closed-extension-finite» (X := (sp3)))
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
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact55, fact56, fact57, fact58, fact59, fact60, fact62, fact63, fact67, fact69, fact71, fact61, fact72, fact73, fact74, fact75, Shared00.fact109, Shared00.fact110, fact76, fact65, Shared00.fact101, fact68, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_false fact62) (dec_false fact63) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact61) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true Shared00.fact109) (dec_true Shared00.fact110) (dec_false fact76) (dec_false fact65) (dec_true Shared00.fact101) (dec_false fact68) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared00.fact106, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact85, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact97, fact87, fact96, fact98, fact100, fact101, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact87) (dec_false fact96) (dec_false fact98) (dec_true fact100) (dec_false fact101) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact86, realises42⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
