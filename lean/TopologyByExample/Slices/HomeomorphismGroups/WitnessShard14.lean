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
private noncomputable abbrev sp3 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)
private noncomputable abbrev sp4 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact2 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact3 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact4 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact6 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact111 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact8 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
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
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic88 _ _ _ Shared02.fact115 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic55 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic88 _ _ _ Shared02.fact103 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic49 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact16 : ¬(Countable (sp2)) :=
  propLogic88 _ _ _ Shared02.fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic9 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact6 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact20 : SecondCountableTopology (sp2) :=
  propLogic124 _ _ _ Shared02.fact95 Shared01.fact101 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic23 _ _ _ fact20 fact6 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact23 : T1Space (sp2) :=
  propLogic124 _ _ _ Shared02.fact104 Shared01.fact109 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact24 : T2Space (sp2) :=
  propLogic124 _ _ _ Shared02.fact90 Shared01.fact110 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact25 : CompactSpace (sp2) :=
  propLogic124 _ _ _ Shared02.fact89 Shared01.fact96 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic124 _ _ _ Shared02.fact110 Shared01.fact99 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic88 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact28 : T0Space (sp2) :=
  propLogic124 _ _ _ Shared02.fact112 Shared01.fact106 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic102 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic19 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic19 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ fact0 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic19 _ _ fact4 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic19 _ _ fact5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35 : Nonempty (sp2) := by
  have h68 : Nonempty TopologyByExample.RigidDendrite := condition9
  let : Nonempty TopologyByExample.RigidDendrite := h68
  have h67 : Nonempty (sp2) := inferInstance
  exact h67
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h69 : Nonempty (sp2) := condition35
  propLogic94 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact37 : T0Space (sp0) :=
  propLogic19 _ _ fact28 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact38 : ¬(T1Space (sp0)) :=
  have _h75 : Nonempty (sp2) := condition35
  propLogic53 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact42 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic102 _ _ fact17 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h85 : Nonempty (sp2) := condition35
  propLogic95 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact46 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic124 _ _ _ Shared02.fact99 Shared01.fact103 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h94 : Nonempty (sp2) := condition35
  propLogic127 _ _ fact46 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact48 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h98 : Nonempty (sp2) := condition35
  propLogic53 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact50 : ¬(T2Space (sp0)) :=
  have _h102 : Nonempty (sp2) := condition35
  propLogic53 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact51 : CompactSpace (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact52 : PreconnectedSpace (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact53 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h109 : Nonempty (sp2) := condition35
  propLogic53 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact54 : ¬(DiscreteTopology (sp0)) :=
  have _h112 : Nonempty (sp2) := condition35
  propLogic53 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact55 : ¬(Finite (sp0)) :=
  propLogic102 _ _ fact27 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact56 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact92 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h119 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h119
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h120 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h121 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic119 _ _ _ _ _ Shared03.fact83 Shared03.fact86 Shared02.fact101 Shared02.fact108 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h124 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h125 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic80 _ _ _ _ _ Shared03.fact83 Shared03.fact87 Shared02.fact102 Shared02.fact108 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic68 _ _ _ Shared03.fact80 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h130 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h131 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic120 _ _ _ _ _ Shared03.fact83 Shared03.fact97 Shared02.fact113 Shared02.fact108 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h134 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h135 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic80 _ _ _ _ _ Shared03.fact83 Shared03.fact84 Shared02.fact91 Shared02.fact108 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ Shared03.fact81 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h143 : (DiscreteTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1
      let : DiscreteTopology TopologyByExample.ThreePointDiscrete := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder)
    have h142 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic1 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) Shared03.fact83 h143
    exact h142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := by
  first
  | infer_instance
  |
    have h144 : (SecondCountableTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ThreePointDiscrete := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
    have h139 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic45 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact63 fact64 h144
    exact h139
private theorem fact66 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic44 _ _ _ _ Shared03.fact82 fact65 Shared03.fact85 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nontrivial TopologyByExample.RigidDendrite := by
  have h147 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h147
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h146 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h148 : Nontrivial TopologyByExample.RigidDendrite := condition67
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ fact66 Shared02.fact94 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact70 : ¬(PreconnectedSpace (sp4)) :=
  have _h154 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h155 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic72 _ _ _ Shared02.fact115 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic55 _ _ _ fact70 fact71 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact73 : ¬(DiscreteTopology (sp4)) :=
  propLogic72 _ _ _ Shared02.fact103 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact74 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic49 _ _ _ fact70 fact73 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact75 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h165 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h166 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic110 _ _ _ _ Shared03.fact83 Shared02.fact108 Shared02.fact106 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact76 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic72 _ _ _ Shared02.fact111 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h171 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h172 : Nonempty TopologyByExample.RigidDendrite := condition9
  propLogic81 _ _ _ _ Shared03.fact83 Shared02.fact109 Shared02.fact108 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact78 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic11 _ _ fact76 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact79 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h179 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  have _h180 : Nontrivial TopologyByExample.RigidDendrite := condition67
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ fact79 Shared02.fact99 fact66 Shared02.fact94 Shared02.fact100 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact81 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact82 : T1Space (sp4) :=
  propLogic70 _ _ _ Shared03.fact96 Shared02.fact104 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : T2Space (sp4) :=
  propLogic70 _ _ _ Shared03.fact95 Shared02.fact90 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact84 : CompactSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact82 Shared02.fact89 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact85 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact91 Shared02.fact110 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact86 : ¬(Finite (sp4)) :=
  propLogic72 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact87 : T0Space (sp4) :=
  propLogic70 _ _ _ Shared03.fact94 Shared02.fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic102 _ _ Shared00.fact116 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact89 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic19 _ _ Shared00.fact100 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact90 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic19 _ _ Shared00.fact111 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact91 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic19 _ _ Shared00.fact97 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact92 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic19 _ _ Shared00.fact123 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact93 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic19 _ _ Shared00.fact101 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h210 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := by
  have h211 : Nonempty TopologyByExample.OpenRigidDendrite := condition94
  let : Nonempty TopologyByExample.OpenRigidDendrite := h211
  have h209 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
  exact h209
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h212 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic94 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact97 : T0Space (sp1) :=
  propLogic19 _ _ Shared00.fact120 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact98 : ¬(T1Space (sp1)) :=
  have _h218 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic53 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact99 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact96 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic102 _ _ Shared00.fact113 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h228 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic95 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact104 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic96 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact103 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h235 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic53 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : ¬(T2Space (sp1)) :=
  have _h239 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic53 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic16 _ _ _ fact97 fact107 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact109 : ¬(CompactSpace (sp1)) :=
  propLogic102 _ _ Shared00.fact99 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact110 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic96 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact111 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact112 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h252 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition95
  propLogic53 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact114 : ¬(DiscreteTopology (sp1)) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact115 : ¬(Finite (sp1)) :=
  propLogic102 _ _ Shared00.fact112 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic61 _ _ _ Shared01.fact54 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nontrivial TopologyByExample.FourPointCrown := by
  have h260 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h260
private theorem fact118 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h261 : Nontrivial TopologyByExample.FourPointCrown := condition117
  have _h262 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic116 _ _ _ _ _ Shared01.fact45 fact66 Shared01.fact46 Shared03.fact86 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact119 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h265 : Nontrivial TopologyByExample.FourPointCrown := condition117
  have _h266 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic116 _ _ _ _ _ Shared01.fact45 fact66 Shared01.fact47 Shared03.fact87 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact120 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic50 _ _ _ Shared03.fact80 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact121 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h271 : Nontrivial TopologyByExample.FourPointCrown := condition117
  have _h272 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic116 _ _ _ _ _ Shared01.fact45 fact66 Shared01.fact57 Shared03.fact97 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact122 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h275 : Nontrivial TopologyByExample.FourPointCrown := condition117
  have _h276 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic51 _ _ _ _ _ Shared01.fact45 fact66 Shared01.fact39 Shared03.fact84 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h279 : Nontrivial TopologyByExample.FourPointCrown := condition117
  have _h280 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact45 fact66 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact124 : T0Space (sp3) :=
  propLogic60 _ _ _ Shared01.fact40 Shared03.fact94 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact125 : ¬(T1Space (sp3)) :=
  propLogic54 _ _ _ Shared01.fact41 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty TopologyByExample.FourPointCrown := by
  have h290 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h290
private theorem fact128 : ¬(PreconnectedSpace (sp3)) :=
  have _h291 : Nonempty TopologyByExample.FourPointCrown := condition127
  have _h292 : Nonempty TopologyByExample.ThreePointDiscrete := condition57
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact129 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact58 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact130 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic55 _ _ _ fact128 fact129 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact131 : ¬(DiscreteTopology (sp3)) :=
  propLogic54 _ _ _ Shared01.fact50 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact132 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic49 _ _ _ fact128 fact131 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact133 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic40 _ _ _ Shared01.fact51 Shared03.fact88 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact134 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact53 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact135 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic79 _ _ _ Shared01.fact52 Shared03.fact90 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact134 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact137 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic117 _ _ _ _ _ _ _ Shared01.fact56 fact63 Shared01.fact55 Shared01.fact50 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact138 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact44 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact140 : ¬(T2Space (sp3)) :=
  propLogic54 _ _ _ Shared01.fact48 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact141 : CompactSpace (sp3) :=
  propLogic60 _ _ _ Shared01.fact38 Shared03.fact82 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic54 _ _ _ Shared01.fact49 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact143 : Finite (sp3) :=
  propLogic60 _ _ _ Shared01.fact37 Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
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
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact56, fact58, fact59, fact60, fact61, fact62, fact68, fact69, fact72, fact74, fact75, fact76, fact77, fact78, fact80, fact81, fact82, fact83, fact84, fact70, fact85, fact73, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact56) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84) (dec_false fact70) (dec_true fact85) (dec_false fact73) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact87, realises37⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact88, fact89, fact90, fact91, fact92, fact93, fact96, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact108, fact98, fact107, fact109, fact111, fact112, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_false fact96) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact98) (dec_false fact107) (dec_false fact109) (dec_true fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact97, realises42⟩
-- 01101100001000000010001: sum(four-point-crown, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) := ⟨fact116, fact118, fact119, fact120, fact121, fact122, fact123, fact126, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact139, fact125, fact140, fact141, fact128, fact142, fact131, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  Core.mk_realises 4457526 (dec_false fact116) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact126) (dec_false fact130) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact125) (dec_false fact140) (dec_true fact141) (dec_false fact128) (dec_false fact142) (dec_false fact131) (dec_true fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact124, realises64⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
