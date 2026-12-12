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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
import TopologyByExample.Theorems.CountableEndomorphisms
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
private noncomputable abbrev sp1 := TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact51 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp1)))
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h9 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := by
  have h12 : Nonempty TopologyByExample.OpenRigidDendrite := condition3
  let : Nonempty TopologyByExample.OpenRigidDendrite := h12
  have h11 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
  exact h11
private theorem fact5 : ¬(PreconnectedSpace (sp1)) :=
  have _h10 : Nonempty TopologyByExample.OpenRigidDendrite := condition3
  have _h13 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition4
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact6 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact54 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic54 _ _ _ fact5 fact6 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact8 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact9 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact10 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact11 : SecondCountableTopology (sp1) :=
  propLogic21 _ _ _ Shared01.fact44 Shared01.fact56 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact12 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic119 _ _ _ fact11 fact0 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact13 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact14 : T1Space (sp1) :=
  propLogic21 _ _ _ Shared01.fact37 Shared01.fact58 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact15 : T2Space (sp1) :=
  propLogic21 _ _ _ Shared01.fact36 Shared01.fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact16 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic21 _ _ _ Shared01.fact49 Shared01.fact55 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact17 : ¬(DiscreteTopology (sp1)) :=
  propLogic16 _ _ _ Shared01.fact47 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact18 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic85 _ _ Shared03.fact73 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact19 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic7 _ _ Shared03.fact67 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact20 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic7 _ _ Shared03.fact70 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact21 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic85 _ _ Shared03.fact66 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact22 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic7 _ _ Shared03.fact76 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact23 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic7 _ _ Shared03.fact68 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty TopologyByExample.RigidDendrite := by
  have h50 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := by
  have h51 : Nonempty TopologyByExample.RigidDendrite := condition24
  let : Nonempty TopologyByExample.RigidDendrite := h51
  have h49 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
  exact h49
private theorem fact26 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h52 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic76 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact27 : T0Space (sp0) :=
  propLogic7 _ _ Shared03.fact75 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact28 : ¬(T1Space (sp0)) :=
  have _h58 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic52 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact29 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact30 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact29 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic85 _ _ Shared03.fact72 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h68 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic77 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact34 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic78 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact35 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact36 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
  propLogic21 _ _ _ Shared03.fact49 Shared01.fact82 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h77 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic104 _ _ fact36 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact38 : ¬(T2Space (sp0)) :=
  have _h81 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic52 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact39 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact27 fact38 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact40 : CompactSpace (sp0) :=
  propLogic78 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact41 : PreconnectedSpace (sp0) :=
  propLogic78 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact42 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h89 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic52 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact43 : ¬(DiscreteTopology (sp0)) :=
  have _h92 : Nonempty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := condition25
  propLogic52 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact44 : ¬(Finite (sp0)) :=
  propLogic85 _ _ Shared03.fact71 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))
private theorem fact45 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
private theorem fact46 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic9 _ _ fact45 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic125 _ _ _ fact46 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact49 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact50 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h103 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h103
private theorem fact52 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h104 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h105 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic95 _ _ _ _ _ fact48 fact50 Shared03.fact51 Shared03.fact58 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : TopologyByExample.CountableEndomorphisms TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact54 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact55 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h112 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h113 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic59 _ _ _ _ _ fact48 fact54 Shared03.fact52 Shared03.fact58 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic125 _ _ _ fact45 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact57 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact58 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h120 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h121 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic96 _ _ _ _ _ fact48 fact57 Shared03.fact63 Shared03.fact58 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact60 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h126 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h127 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic59 _ _ _ _ _ fact48 fact59 Shared03.fact41 Shared03.fact58 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact62 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h137 : (DiscreteTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1
      let : DiscreteTopology TopologyByExample.ThreePointDiscrete := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder)
    have h136 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic3 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) fact48 h137
    exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := by
  first
  | infer_instance
  |
    have h138 : (SecondCountableTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ThreePointDiscrete := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
    have h133 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic35 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact62 fact63 h138
    exact h133
private theorem fact65 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact66 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic34 _ _ _ _ fact61 fact64 fact65 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nontrivial TopologyByExample.RigidDendrite := by
  have h143 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h143
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h142 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h144 : Nontrivial TopologyByExample.RigidDendrite := condition67
  propLogic60 _ _ _ _ _ _ _ _ _ _ _ fact66 Shared03.fact44 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic12 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact70 : ¬(PreconnectedSpace (sp2)) :=
  have _h150 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h151 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact71 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic61 _ _ _ Shared03.fact65 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic54 _ _ _ fact70 fact71 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact73 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact68 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact74 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h159 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h160 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic91 _ _ _ _ fact48 Shared03.fact58 Shared03.fact56 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact75 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic61 _ _ _ Shared03.fact61 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact76 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h165 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h166 : Nonempty TopologyByExample.RigidDendrite := condition24
  propLogic63 _ _ _ _ fact48 Shared03.fact59 Shared03.fact58 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact75 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact78 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h173 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  have _h174 : Nontrivial TopologyByExample.RigidDendrite := condition67
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ fact78 Shared03.fact49 fact66 Shared03.fact44 Shared03.fact50 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic12 _ _ fact69 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact81 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact82 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact83 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact82 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact84 : T1Space (sp2) :=
  propLogic62 _ _ _ fact83 Shared03.fact54 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact85 : T2Space (sp2) :=
  propLogic62 _ _ _ fact82 Shared03.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact86 : CompactSpace (sp2) :=
  propLogic62 _ _ _ fact61 Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact87 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic62 _ _ _ fact81 Shared03.fact60 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(DiscreteTopology (sp2)) :=
  propLogic61 _ _ _ Shared03.fact53 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact89 : ¬(Finite (sp2)) :=
  propLogic61 _ _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact90 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact91 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact92 : T0Space (sp2) :=
  propLogic62 _ _ _ fact91 Shared03.fact62 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact93 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h205 : Nonempty TopologyByExample.ThreePointDiscrete := condition51
  propLogic8 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact94 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact95 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact96 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic19 _ _ _ fact48 fact45 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact98 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact99 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact100 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic8 _ _ fact99 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact101 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic9 _ _ fact45 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact102 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogic13 _ _ _ fact48 fact101 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact103 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic0 _ _ _ fact48 fact101 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
-- 01101100000000001100100: three-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨Shared00.fact74, Shared00.fact58, Shared00.fact70, Shared00.fact55, Shared00.fact79, Shared00.fact59, fact1, fact2, fact7, fact8, Shared00.fact73, fact0, fact9, fact10, fact12, fact13, fact14, fact15, Shared00.fact57, fact5, fact16, fact17, Shared00.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  Core.mk_realises 1245238 (dec_false Shared00.fact74) (dec_true Shared00.fact58) (dec_true Shared00.fact70) (dec_false Shared00.fact55) (dec_true Shared00.fact79) (dec_true Shared00.fact59) (dec_false fact1) (dec_false fact2) (dec_false fact7) (dec_false fact8) (dec_false Shared00.fact73) (dec_false fact0) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_true fact15) (dec_false Shared00.fact57) (dec_false fact5) (dec_true fact16) (dec_false fact17) (dec_false Shared00.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, Shared00.fact78, realises33⟩
-- 01101100000010000011000: open-extension(three-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact18, fact19, fact20, fact21, fact22, fact23, fact26, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact37, fact39, fact28, fact38, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact28) (dec_false fact38) (dec_true fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, fact27, realises36⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact47, fact52, fact55, fact56, fact58, fact60, fact68, fact69, fact72, fact73, fact74, fact75, fact76, fact77, fact79, fact80, fact84, fact85, fact86, fact70, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact47) (dec_true fact52) (dec_true fact55) (dec_false fact56) (dec_true fact58) (dec_true fact60) (dec_false fact68) (dec_false fact69) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_false fact70) (dec_true fact87) (dec_false fact88) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact92, realises37⟩
-- 01101111101101111110111: three-point-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨fact46, fact50, fact54, fact45, fact57, fact59, fact95, fact94, fact96, fact97, fact98, fact100, fact102, fact99, fact65, fact93, fact83, fact82, fact61, fact103, fact81, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false fact46) (dec_true fact50) (dec_true fact54) (dec_false fact45) (dec_true fact57) (dec_true fact59) (dec_true fact95) (dec_true fact94) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_true fact100) (dec_false fact102) (dec_true fact99) (dec_true fact65) (dec_true fact93) (dec_true fact83) (dec_true fact82) (dec_true fact61) (dec_false fact103) (dec_true fact81) (dec_true fact48) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, fact91, realises39⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
