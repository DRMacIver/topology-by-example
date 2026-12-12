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
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.SuslinCantorCone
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp3 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev sp4 := (Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp5 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (ℚ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic31 _ _ Shared02.fact170 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared02.fact158 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared02.fact156 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared02.fact148 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared02.fact147 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic31 _ _ Shared02.fact151 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp7) :=
  propLogic33 _ _ Shared02.fact175 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp7)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic33 _ _ Shared02.fact160 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(T2Space (sp7)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp7)))
private theorem fact20 : ¬(CompactSpace (sp7)) :=
  propLogic31 _ _ Shared02.fact150 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact21 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact22 : PreconnectedSpace (sp7) :=
  propLogic14 _ _ fact21 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic13 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp7)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  propLogic31 _ _ Shared02.fact149 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact25 : ¬(DiscreteTopology (sp7)) :=
  propLogic13 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact26 : ¬(Finite (sp7)) :=
  propLogic31 _ _ Shared02.fact157 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact27 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact28 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic60 _ _ _ Shared02.fact153 Shared02.fact156 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (ℚ)))
private theorem fact29 : ¬(IndiscreteTopology ℚ) :=
  propLogic7 _ _ Shared02.fact150 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact30 : ¬(PreconnectedSpace ℚ) :=
  propLogic53 _ _ _ Shared02.fact176 fact29 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic3 _ _ fact31 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic3 _ _ fact33 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic3 _ _ fact35 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact38 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic3 _ _ fact37 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact39 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact40 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic3 _ _ fact39 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h87 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty ℕ := by
  have h90 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h90
  have h89 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h90
    exact (inferInstance))
  exact h89
private theorem fact43 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h88 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  have _h91 : Nonempty ℕ := condition42
  propLogic98 _ _ _ _ _ Shared00.fact192 Shared01.fact156 Shared00.fact189 Shared01.fact131 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic4 _ _ fact43 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h97 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  let : Nonempty TopologyByExample.OpenRigidDendrite := h97
  have h95 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h95
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h98 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact48 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic89 _ _ _ Shared00.fact213 Shared03.fact212 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact49 : T0Space (sp1) :=
  propLogic4 _ _ fact48 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact50 : ¬(T1Space (sp1)) :=
  have _h106 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact52 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact54 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h115 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  have _h116 : Nonempty ℕ := condition42
  propLogic108 _ _ _ _ Shared00.fact192 Shared01.fact156 Shared00.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic3 _ _ fact54 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact56 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h120 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact57 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact58 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h127 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact60 : ¬(T2Space (sp1)) :=
  have _h131 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ _ fact49 fact60 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact62 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic84 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact63 : ¬(CompactSpace (sp1)) :=
  propLogic3 _ _ fact62 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact64 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact65 : PreconnectedSpace (sp1) :=
  propLogic14 _ _ fact64 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic13 _ _ fact60 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h146 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact68 : ¬(DiscreteTopology (sp1)) :=
  propLogic13 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact69 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact70 : ¬(Finite (sp1)) :=
  propLogic3 _ _ fact69 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic3 _ _ fact31 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact72 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic3 _ _ fact33 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact73 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic3 _ _ fact35 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact74 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic3 _ _ fact37 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic3 _ _ fact39 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact76 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic4 _ _ fact43 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h166 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact78 : T0Space (sp2) :=
  propLogic4 _ _ fact48 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact79 : ¬(T1Space (sp2)) :=
  have _h172 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact81 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact82 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic3 _ _ fact54 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact84 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h182 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact85 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact86 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact87 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic89 _ _ _ Shared00.fact198 Shared01.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h191 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic183 _ _ fact87 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact89 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h195 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact89 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact91 : ¬(T2Space (sp2)) :=
  have _h199 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact92 : CompactSpace (sp2) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact93 : PreconnectedSpace (sp2) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h206 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact95 : ¬(DiscreteTopology (sp2)) :=
  have _h209 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition46
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact96 : ¬(Finite (sp2)) :=
  propLogic3 _ _ fact69 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact97 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic184 _ _ Shared00.fact248 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact98 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic184 _ _ Shared00.fact238 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact99 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic184 _ _ Shared00.fact233 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact100 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic184 _ _ Shared00.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact101 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic184 _ _ Shared00.fact220 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact102 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact241 Shared00.fact241 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact103 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact243 Shared00.fact243 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact104 : T2Space (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact251 Shared00.fact251 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact105 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic136 _ _ _ _ fact102 fact103 fact104 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact106 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact107 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact108 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty ℝ := by
  have h237 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h237
private theorem fact110 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h238 : Nonempty ℝ := condition109
  have _h239 : Nonempty ℝ := condition109
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact111 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic185 _ _ Shared00.fact255 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact112 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic85 _ _ _ fact110 fact111 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact113 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic185 _ _ Shared00.fact235 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact114 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic79 _ _ _ fact110 fact113 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact115 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic186 _ _ Shared00.fact239 Shared00.fact239 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact116 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact246 Shared00.fact246 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact117 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic187 _ _ Shared00.fact240 Shared00.fact240 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact118 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic186 _ _ Shared00.fact245 Shared00.fact245 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact119 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact120 : T1Space (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact252 Shared00.fact252 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact121 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic185 _ _ Shared00.fact223 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact122 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact244 Shared00.fact244 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact123 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic185 _ _ Shared00.fact237 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact124 : T0Space (ℝ ⊕ ℝ) :=
  propLogic50 _ _ Shared00.fact253 Shared00.fact253 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition125 : Nonempty Unit := by
  have h267 : Nonempty Unit := inferInstance
  exact h267
private theorem fact126 : TopologyByExample.RigidSpace (sp5) :=
  have _h268 : Nonempty Unit := condition125
  have _h269 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared00.fact192 Shared00.fact157 Shared00.fact184 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact127 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h272 : Nonempty Unit := condition125
  have _h273 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic189 _ _ _ _ _ Shared00.fact164 Shared00.fact169 Shared00.fact203 Shared00.fact209 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact128 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h276 : Nonempty Unit := condition125
  have _h277 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact166 Shared00.fact204 Shared00.fact209 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact129 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h280 : Nonempty Unit := condition125
  have _h281 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact158 Shared00.fact185 Shared00.fact209 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact130 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h284 : Nonempty Unit := condition125
  have _h285 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic190 _ _ _ _ _ Shared00.fact164 Shared00.fact182 Shared00.fact214 Shared00.fact209 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact131 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h288 : Nonempty Unit := condition125
  have _h289 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact162 Shared00.fact189 Shared00.fact209 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact132 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h292 : Nonempty Unit := condition125
  have _h293 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared00.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact133 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact134 : ¬(PreconnectedSpace (sp5)) :=
  have _h299 : Nonempty Unit := condition125
  have _h300 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact135 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact136 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact134 fact135 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact137 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ Shared00.fact207 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact138 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact134 fact137 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact139 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h310 : Nonempty Unit := condition125
  have _h311 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic168 _ _ _ _ Shared00.fact164 Shared00.fact209 Shared00.fact208 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact140 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact141 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h316 : Nonempty Unit := condition125
  have _h317 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared00.fact209 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact142 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h322 : Nonempty Unit := condition125
  have _h323 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact177 Shared00.fact198 Shared00.fact183 Shared00.fact192 Shared00.fact202 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact144 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact133 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact145 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact181 Shared00.fact194 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact146 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact180 Shared00.fact193 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact147 : ¬(CompactSpace (sp5)) :=
  propLogic105 _ _ _ Shared00.fact188 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact148 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic95 _ _ _ Shared00.fact173 Shared00.fact211 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact149 : ¬(Finite (sp5)) :=
  propLogic105 _ _ _ Shared00.fact195 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact150 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact179 Shared00.fact213 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact151 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem fact152 : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact153 : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem fact154 : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact155 : T1Space TopologyByExample.PostOfficeMetric :=
  propLogic14 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact156 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem fact157 : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic13 _ _ fact156 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogic32 _ _ _ _ fact152 fact155 fact157 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact159 : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogic13 _ _ fact156 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact160 : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact161 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic32 _ _ _ _ fact152 fact155 fact160 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact162 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact163 : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum := Cardinal.mk_complex
private theorem fact164 : ¬(Cardinal.mk TopologyByExample.PostOfficeMetric < Cardinal.continuum) :=
  propLogic69 _ _ fact163 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact165 : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact166 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic8 _ _ _ fact162 fact165 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact167 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic24 _ _ _ _ fact152 fact155 fact160 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact168 : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact169 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic35 _ _ _ _ fact168 fact152 fact160 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact170 : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogic14 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact171 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact172 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogic37 _ _ _ _ _ fact152 fact168 fact171 fact156 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact173 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic8 _ _ _ fact152 fact157 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact174 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic13 _ _ fact173 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact175 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact176 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact173 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact177 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic69 _ _ fact151 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact178 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact179 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact180 : ParacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact181 : TopologyByExample.MetacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic14 _ _ fact180 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact182 : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
private theorem fact183 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic69 _ _ fact182 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact184 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact185 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogic12 _ _ _ fact181 fact184 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogic9 _ _ fact185 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact187 : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact188 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogic45 _ _ _ fact178 fact187 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact189 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem fact190 : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact191 : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogic53 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact192 : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.PostOfficeMetric := by
  have h413 : Nonempty TopologyByExample.PostOfficeMetric := inferInstance
  exact h413
private theorem fact194 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h412 : Nonempty ℕ := condition42
  have _h414 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact146 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact195 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  have _h417 : Nonempty ℕ := condition42
  have _h418 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact138 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact196 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  have _h421 : Nonempty ℕ := condition42
  have _h422 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact136 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact197 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  have _h425 : Nonempty ℕ := condition42
  have _h426 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact127 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact198 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  have _h429 : Nonempty ℕ := condition42
  have _h430 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact153 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact199 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  have _h433 : Nonempty ℕ := condition42
  propLogic154 _ _ _ _ Shared03.fact215 fact154 fact172 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact200 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact210 fact152 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact201 : ¬(DiscreteTopology (sp6)) :=
  have _h439 : Nonempty ℕ := condition42
  propLogic25 _ _ fact157 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact202 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic8 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp6)))
private theorem fact203 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact204 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact205 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  have _h447 : Nonempty ℕ := condition42
  have _h448 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic155 _ _ _ _ _ Shared01.fact139 Shared01.fact157 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact206 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared01.fact140 fact162 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact207 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic34 _ _ _ fact200 fact201 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp6)))
private theorem fact208 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  have _h455 : Nonempty ℕ := condition42
  have _h456 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic92 _ _ _ Shared01.fact141 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact209 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact210 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic192 _ _ _ _ _ Shared03.fact203 fact186 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact211 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact203 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact212 : T1Space (sp6) :=
  propLogic38 _ _ _ Shared03.fact216 fact155 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact213 : T2Space (sp6) :=
  propLogic38 _ _ _ Shared03.fact215 fact154 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact214 : ¬(CompactSpace (sp6)) :=
  have _h469 : Nonempty ℕ := condition42
  have _h470 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic94 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact215 : ¬(PreconnectedSpace (sp6)) :=
  have _h473 : Nonempty ℕ := condition42
  have _h474 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic94 _ _ _ Shared01.fact133 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact216 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact214 fact153 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact217 : ¬(Finite (sp6)) :=
  have _h479 : Nonempty ℕ := condition42
  have _h480 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact218 : T0Space (sp6) :=
  propLogic38 _ _ _ Shared03.fact212 fact192 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact219 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic80 _ _ _ Shared03.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact220 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic80 _ _ _ Shared03.fact55 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact221 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic80 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact222 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic80 _ _ _ Shared03.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact223 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic80 _ _ _ Shared03.fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact224 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact151 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty (ℕ → Bool) := by
  have h497 : Nonempty (ℕ → Bool) := inferInstance
  exact h497
private theorem fact226 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h498 : Nonempty (ℕ → Bool) := condition225
  have _h499 : Nonempty ℚ := condition6
  propLogic124 _ _ _ Shared03.fact61 Shared02.fact167 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact227 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic13 _ _ fact226 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact228 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact229 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h507 : Nonempty (ℕ → Bool) := condition225
  have _h508 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact230 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic86 _ _ _ Shared03.fact40 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact231 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic79 _ _ _ fact229 fact230 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℚ))) (h2 := h2))
private theorem fact232 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic29 _ _ _ Shared03.fact56 Shared02.fact160 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact233 : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared03.fact64 Shared02.fact169 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact234 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic88 _ _ _ Shared03.fact58 Shared02.fact166 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact235 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic29 _ _ _ Shared03.fact34 Shared02.fact168 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact236 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic157 _ _ _ _ _ _ _ Shared03.fact69 Shared02.fact171 Shared02.fact153 Shared02.fact154 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact237 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic13 _ _ fact227 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact238 : T1Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared03.fact73 Shared02.fact174 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact239 : T2Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared03.fact74 Shared02.fact173 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact240 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic84 _ _ _ Shared02.fact150 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact241 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared03.fact63 Shared02.fact161 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact242 : ¬(Finite ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic86 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact243 : T0Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared03.fact38 Shared02.fact175 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact244 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact245 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact246 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact247 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact248 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact249 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic81 _ _ _ fact172 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact250 : TotallyDisconnectedSpace TopologyByExample.PostOfficeMetric :=
  propLogic36 _ _ _ fact152 fact155 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition251 : Nontrivial (CofiniteTopology ℕ) := by
  have h553 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h553
  have h552 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h553
    exact (inferInstance))
  exact h552
private theorem fact252 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h554 : Nontrivial (CofiniteTopology ℕ) := condition251
  have _h555 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact250 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact253 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ fact252 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition254 : Nonempty (CofiniteTopology ℕ) := by
  have h562 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h562
  have h561 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h562
    exact (inferInstance))
  exact h561
private theorem fact255 : ¬(PreconnectedSpace (sp3)) :=
  have _h563 : Nonempty (CofiniteTopology ℕ) := condition254
  have _h564 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact256 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact257 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact255 fact256 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact258 : ¬(DiscreteTopology (sp3)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact259 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact255 fact258 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact260 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic29 _ _ _ Shared01.fact117 fact162 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact261 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic84 _ _ _ fact177 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact262 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h578 : Nontrivial (CofiniteTopology ℕ) := condition251
  have _h579 : Nonempty TopologyByExample.PostOfficeMetric := condition193
  propLogic100 _ _ _ _ Shared01.fact112 fact250 fact178 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact263 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact261 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact264 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic84 _ _ _ fact185 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact265 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact264 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact266 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact266 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact268 : T1Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact99 fact155 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact269 : ¬(T2Space (sp3)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact270 : ¬(CompactSpace (sp3)) :=
  propLogic84 _ _ _ fact159 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact271 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact272 : ¬(Finite (sp3)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact273 : T0Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact100 fact192 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty Bool := by
  have h607 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h607
  have h606 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h607
    exact (inferInstance))
  exact h606
private theorem fact276 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h608 : Nonempty Bool := condition275
  have _h609 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic193 _ _ _ _ _ Shared03.fact35 Shared02.fact61 Shared00.fact203 Shared00.fact209 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact277 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h612 : Nonempty Bool := condition275
  have _h613 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact62 Shared00.fact204 Shared00.fact209 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact278 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h616 : Nonempty Bool := condition275
  have _h617 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact49 Shared00.fact185 Shared00.fact209 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact279 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h620 : Nonempty Bool := condition275
  have _h621 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic194 _ _ _ _ _ Shared03.fact35 Shared02.fact79 Shared00.fact214 Shared00.fact209 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact280 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h624 : Nonempty Bool := condition275
  have _h625 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact56 Shared00.fact189 Shared00.fact209 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact281 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h628 : Nonempty Bool := condition275
  have _h629 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared00.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact282 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact281 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact283 : ¬(PreconnectedSpace (sp4)) :=
  have _h635 : Nonempty Bool := condition275
  have _h636 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact284 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic84 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact285 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact283 fact284 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact286 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ Shared00.fact207 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact287 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact283 fact286 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact288 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h646 : Nonempty Bool := condition275
  have _h647 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic168 _ _ _ _ Shared03.fact35 Shared00.fact209 Shared00.fact208 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact289 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact290 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h652 : Nonempty Bool := condition275
  have _h653 : Nonempty TopologyByExample.OpenRigidDendrite := condition45
  propLogic97 _ _ _ _ Shared03.fact35 Shared00.fact210 Shared00.fact209 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact291 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact289 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h658 : Nonempty Bool := condition275
  have _h659 : Nontrivial TopologyByExample.OpenRigidDendrite := condition41
  propLogic195 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact74 Shared00.fact198 Shared03.fact76 Shared00.fact192 Shared00.fact202 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact282 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact294 : T1Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact72 Shared00.fact194 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact295 : T2Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact71 Shared00.fact193 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact296 : ¬(CompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared00.fact188 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact62 Shared00.fact211 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(Finite (sp4)) :=
  propLogic84 _ _ _ Shared00.fact195 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact37 Shared00.fact213 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : LocallyCompactSpace Unit :=
  propLogic48 _ _ _ Shared00.fact167 Shared00.fact161 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
private theorem fact301 : AlexandrovDiscrete Prop :=
  propLogic14 _ _ Shared01.fact257 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact302 : LocallyCompactSpace Prop :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
private theorem fact303 : LocallyCompactSpace (Unit ⊕ Prop) :=
  propLogic196 _ _ _ fact300 fact302 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (Prop)))
private theorem fact304 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nontrivial Prop := by
  have h686 : Nontrivial Prop := inferInstance
  exact h686
private theorem fact306 : TopologyByExample.RigidSpace (Unit ⊕ Prop) :=
  have _h685 : Nonempty Unit := condition125
  have _h687 : Nontrivial Prop := condition305
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared01.fact265 Shared00.fact157 Shared01.fact271 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Prop)))
private theorem fact307 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
private theorem fact308 : TopologyByExample.RigidSpace (sp0) :=
  propLogic198 _ _ _ _ _ _ _ _ _ _ fact303 fact304 fact306 fact307 («conditional_rule.sum-lc-nlc-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact309 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic14 _ _ fact308 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact310 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic14 _ _ fact309 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact311 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic14 _ _ fact308 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp0)))
private theorem fact312 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact313 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic14 _ _ fact308 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact314 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h703 : Nonempty Unit := condition125
  propLogic14 _ _ Shared00.fact163 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
private theorem fact315 : TopologyByExample.HasIsolatedPoint (Unit ⊕ Prop) :=
  propLogic199 _ _ _ fact314 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (Prop)))
private theorem fact316 : ¬(DiscreteTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology
private theorem fact317 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic200 _ _ _ _ _ _ _ _ _ _ _ _ _ fact315 fact316 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact318 : T0Space (Unit ⊕ Prop) :=
  propLogic196 _ _ _ Shared00.fact179 Shared01.fact259 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Prop)))
private theorem fact319 : T0Space TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact320 : T0Space (sp0) :=
  propLogic95 _ _ _ fact318 fact319 («conditional_rule.sum-t0» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact321 : ¬(T1Space (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact260 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Prop)))
private theorem fact322 : ¬(T1Space (sp0)) :=
  propLogic94 _ _ _ fact321 («conditional_rule.sum-t1» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact323 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact320 fact322 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition324 : Nonempty (Unit ⊕ Prop) := by
  have h722 : Nonempty Unit := condition125
  let : Nonempty Unit := h722
  have h721 : Nonempty (Unit ⊕ Prop) := inferInstance
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition325 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have h724 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
  exact h724
private theorem fact326 : ¬(PreconnectedSpace (sp0)) :=
  have _h723 : Nonempty (Unit ⊕ Prop) := condition324
  have _h725 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition325
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact327 : ¬(TotallySeparatedSpace (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact274 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Prop)))
private theorem fact328 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic94 _ _ _ fact327 («conditional_rule.sum-totally-separated» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact329 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact326 fact328 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact330 : ¬(DiscreteTopology (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact268 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Prop)))
private theorem fact331 : ¬(DiscreteTopology (sp0)) :=
  propLogic94 _ _ _ fact330 («conditional_rule.sum-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact332 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact326 fact331 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact333 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  have _h743 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition325
  propLogic201 _ _ fact304 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact334 : ¬(CompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic13 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact335 : ¬(Finite TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic7 _ _ fact334 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact336 : ¬(Finite (sp0)) :=
  propLogic105 _ _ _ fact335 («conditional_rule.sum-finite» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact337 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic8 _ _ _ fact308 fact336 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp0)))
private theorem fact338 : ¬(TopologyByExample.OpenOrbitsSpace (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact270 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Prop)))
private theorem fact339 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic94 _ _ _ fact338 («conditional_rule.sum-open-orbits» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact340 : ¬(Subsingleton (sp0)) :=
  propLogic7 _ _ fact331 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact341 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic44 _ _ _ fact308 fact340 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (sp0)) (h2 := h2))
private theorem fact342 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact339 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact343 : SecondCountableTopology (Unit ⊕ Prop) :=
  propLogic196 _ _ _ Shared00.fact176 Shared01.fact273 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (Prop)))
private theorem fact344 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
private theorem fact345 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact346 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
private theorem fact347 : SecondCountableTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic28 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact348 : TopologyByExample.ScatteredSpace Unit :=
  propLogic1 _ _ Shared00.fact164 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact349 : TopologyByExample.ScatteredSpace (Unit ⊕ Prop) :=
  propLogic196 _ _ _ fact348 Shared01.fact272 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (Prop)))
private theorem fact350 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic167 _ _ _ _ _ _ _ fact343 fact347 fact349 fact330 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact351 : ¬(CompletelyRegularSpace (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact263 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Prop)))
private theorem fact352 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic94 _ _ _ fact351 («conditional_rule.sum-completely-regular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact352 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact354 : ¬(T2Space (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact266 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Prop)))
private theorem fact355 : ¬(T2Space (sp0)) :=
  propLogic94 _ _ _ fact354 («conditional_rule.sum-t2» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact356 : ¬(CompactSpace (sp0)) :=
  propLogic105 _ _ _ fact334 («conditional_rule.sum-compact» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact357 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ Prop)) :=
  propLogic138 _ _ _ Shared01.fact267 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Prop)))
private theorem fact358 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ fact357 («conditional_rule.sum-metrizable» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact9, fact18, fact20, fact22, fact23, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact9) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact8, realises0⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨Shared02.fact170, Shared02.fact158, Shared02.fact156, Shared02.fact148, Shared02.fact147, Shared02.fact151, Shared02.fact159, Shared02.fact146, fact27, fact28, Shared02.fact160, Shared02.fact169, Shared02.fact166, Shared02.fact168, Shared02.fact155, Shared02.fact145, Shared02.fact174, Shared02.fact173, Shared02.fact150, fact30, Shared02.fact161, Shared02.fact154, Shared02.fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false Shared02.fact170) (dec_false Shared02.fact158) (dec_false Shared02.fact156) (dec_false Shared02.fact148) (dec_false Shared02.fact147) (dec_false Shared02.fact151) (dec_true Shared02.fact159) (dec_true Shared02.fact146) (dec_true fact27) (dec_false fact28) (dec_true Shared02.fact160) (dec_true Shared02.fact169) (dec_false Shared02.fact166) (dec_true Shared02.fact168) (dec_false Shared02.fact155) (dec_true Shared02.fact145) (dec_true Shared02.fact174) (dec_true Shared02.fact173) (dec_false Shared02.fact150) (dec_false fact30) (dec_true Shared02.fact161) (dec_false Shared02.fact154) (dec_false Shared02.fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact175, realises3⟩
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact32, fact34, fact36, fact38, fact40, fact44, fact47, fact51, fact52, fact53, fact55, fact56, fact57, fact58, fact59, fact61, fact50, fact60, fact63, fact65, fact66, fact68, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_true fact44) (dec_false fact47) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact50) (dec_false fact60) (dec_false fact63) (dec_true fact65) (dec_false fact66) (dec_false fact68) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact49, realises7⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact88, fact90, fact79, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact79) (dec_false fact91) (dec_true fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact78, realises8⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact97, fact98, fact99, fact100, fact101, fact105, fact108, fact107, fact112, fact114, fact115, fact116, fact117, fact118, fact119, fact106, fact120, fact104, fact121, fact110, fact122, fact113, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact105) (dec_true fact108) (dec_true fact107) (dec_false fact112) (dec_false fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_true fact118) (dec_true fact119) (dec_true fact106) (dec_true fact120) (dec_true fact104) (dec_false fact121) (dec_false fact110) (dec_true fact122) (dec_false fact113) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact124, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact136, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact134, fact148, fact137, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact134) (dec_true fact148) (dec_false fact137) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact150, realises50⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact158, fact161, fact166, fact167, fact169, fact172, fact173, fact174, fact175, fact176, fact162, fact177, fact178, fact179, fact186, fact188, fact155, fact154, fact159, fact191, fact153, fact157, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact158) (dec_false fact161) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact162) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_true fact186) (dec_false fact188) (dec_true fact155) (dec_true fact154) (dec_false fact159) (dec_false fact191) (dec_true fact153) (dec_false fact157) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact192, realises88⟩
-- 00000000001000101100100: product(discrete-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (T2Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.PostOfficeMetric)))) := ⟨fact194, fact195, fact196, fact197, fact198, fact199, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact201, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((ℕ) × (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  Core.mk_realises 1262592 (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact201) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.PostOfficeMetric)), inferInstance, fact218, realises110⟩
-- 00000000001101001100100: sum(cantor-set, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ)))) ∧ (T1Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (T2Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (ℚ)))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact226, fact227, fact228, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact229, fact241, fact230, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((ℕ → Bool) ⊕ (ℚ)) = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  Core.mk_realises 1256448 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact229) (dec_true fact241) (dec_false fact230) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℚ)), inferInstance, fact243, realises126⟩
-- 00000000001010101000000: sum(cofinite-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact252, fact253, fact257, fact259, fact260, fact261, fact262, fact263, fact265, fact267, fact268, fact269, fact270, fact255, fact271, fact258, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (87040 : Nat).testBit i.val) :=
  Core.mk_realises 87040 (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact252) (dec_false fact253) (dec_false fact257) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_true fact265) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact255) (dec_false fact271) (dec_false fact258) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)), inferInstance, fact273, realises146⟩
-- 01111100000010001100100: sum(finite-discrete, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact285, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact283, fact297, fact286, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  Core.mk_realises 1249342 (dec_false fact274) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact283) (dec_true fact297) (dec_false fact286) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact299, realises155⟩
-- 11111100000010000000000: sum(point-plus-sierpinski, rigid-nowhere-locally-compact-polish)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.RigidSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T1Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T2Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(CompactSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(PreconnectedSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(DiscreteTopology ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(Finite ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact317, fact323, fact329, fact332, fact337, fact339, fact341, fact342, fact350, fact353, fact322, fact355, fact356, fact326, fact358, fact331, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)) = (fun i ↦ (4159 : Nat).testBit i.val) :=
  Core.mk_realises 4159 (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_false fact317) (dec_false fact323) (dec_false fact329) (dec_false fact332) (dec_false fact337) (dec_false fact339) (dec_true fact341) (dec_false fact342) (dec_false fact350) (dec_false fact353) (dec_false fact322) (dec_false fact355) (dec_false fact356) (dec_false fact326) (dec_false fact358) (dec_false fact331) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4159 : Nat).testBit i.val) :=
  ⟨((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)), inferInstance, fact320, realises179⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
