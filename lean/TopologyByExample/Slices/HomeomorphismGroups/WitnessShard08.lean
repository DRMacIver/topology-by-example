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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
import TopologyByExample.Spaces.LexicographicHomogeneous
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.CompactOpenHomeoProducts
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PowerGroups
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
import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)
private noncomputable abbrev sp2 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp3 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
private noncomputable abbrev sp4 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp6 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := ℕ → (TopologyByExample.NaturalsSupercontinuumPower)
private noncomputable abbrev sp8 := (TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp9 := (CofiniteTopology ℕ) ⊕ (OnePoint ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic35 _ _ Shared03.fact293 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ Shared03.fact290 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ Shared03.fact287 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ Shared03.fact276 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic35 _ _ Shared03.fact296 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic33 _ _ Shared03.fact285 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h15 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h16 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h16
  have h14 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h14
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h17 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic154 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact9 : T0Space (sp5) :=
  propLogic33 _ _ Shared03.fact294 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : ¬(T1Space (sp5)) :=
  have _h23 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact14 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  propLogic35 _ _ Shared03.fact291 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic155 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact18 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h40 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact19 : ¬(T2Space (sp5)) :=
  have _h44 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ _ fact9 fact19 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp5)))
private theorem fact21 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic83 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact22 : ¬(CompactSpace (sp5)) :=
  propLogic35 _ _ fact21 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : PreconnectedSpace (sp5) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp5)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h59 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : ¬(DiscreteTopology (sp5)) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp5)))
private theorem fact28 : ¬(Finite (sp5)) :=
  propLogic35 _ _ Shared03.fact288 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ Shared03.fact193 Shared03.fact185 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact30 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact31 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic80 _ _ _ _ Shared03.fact173 Shared03.fact204 Shared03.fact197 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact32 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ Shared03.fact200 Shared03.fact191 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact34 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact35 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact36 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact37 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic1 _ _ Shared01.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact38 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic0 _ _ Shared01.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact39 : PreconnectedSpace Unit :=
  propLogic1 _ _ Shared01.fact193 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact40 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact41 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact42 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact43 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic183 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic183 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact45 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic183 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact46 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic44 _ _ _ Shared00.fact218 Shared00.fact224 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact47 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic17 _ _ _ fact46 Shared00.fact213 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty (OnePoint ℕ) := by
  have h99 : Nonempty (OnePoint ℕ) := inferInstance
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty ℕ := by
  have h102 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h102
  have h101 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h102
    exact (inferInstance))
  exact h101
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h100 : Nonempty (OnePoint ℕ) := condition48
  have _h103 : Nonempty ℕ := condition49
  propLogic98 _ _ _ fact47 Shared02.fact140 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact52 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact53 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h111 : Nonempty (OnePoint ℕ) := condition48
  have _h112 : Nonempty ℕ := condition49
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact54 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic71 _ _ _ Shared00.fact213 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic91 _ _ _ fact53 fact54 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact60 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ Shared00.fact215 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact61 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic143 _ _ _ _ _ _ _ fact60 Shared02.fact146 Shared00.fact218 Shared00.fact213 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact62 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic28 _ _ _ fact58 fact62 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact64 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic184 _ _ _ Shared00.fact224 Shared02.fact150 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact65 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic184 _ _ _ Shared00.fact226 Shared02.fact149 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact66 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic185 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact67 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic184 _ _ _ Shared00.fact216 Shared02.fact141 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact68 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact69 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic184 _ _ _ Shared00.fact220 Shared03.fact279 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have h139 : ∃ a b : TopologyByExample.Spaces.Incidence.mixed.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.mixed_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nonabelian := h139
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h140 : (TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.RigidSpace (sp4) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h137 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.RigidSpace (sp4)) fact70 h140
  exact h137
private theorem fact72 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have h143 : ∃ g : TopologyByExample.Spaces.Incidence.mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.mixed_order
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nontorsion := h143
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h144 : (TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp4) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h141 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact72 h144
  exact h141
private theorem fact74 : Countable (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
private theorem fact75 : TopologyByExample.UniquelyHomogeneousSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h148 : (Countable (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.CountableHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp4))
  have h145 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic9 (Countable (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact74 fact75 h148
  exact h145
private theorem fact77 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TopologyByExample.HomogeneousSpace (sp4) := by
  have h151 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h150 : TopologyByExample.HomogeneousSpace (sp4) := propLogic1 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact75 h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h153 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h152 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic10 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact75 fact70 h153
  exact h152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h155 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h154 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) fact79 h155
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h157 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h156 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact78 h157
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h159 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h158 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic0 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact78 h159
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(Subsingleton (sp4)) := by
  have h162 : (Subsingleton (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : Subsingleton (sp4) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h161 : ¬(Subsingleton (sp4)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (Subsingleton (sp4)) fact70 h162
  exact h161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := by
  have h163 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h160 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact75 fact83 h163
  exact h160
private theorem fact85 : T1Space (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : T0Space (sp4) := by
  have h167 : (T1Space (sp4)) → (T0Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T1Space (sp4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp4))
  have h165 : T0Space (sp4) := propLogic1 (T0Space (sp4)) (T1Space (sp4)) fact85 h167
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(DiscreteTopology (sp4)) := by
  have h169 : (DiscreteTopology (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : DiscreteTopology (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h168 : ¬(DiscreteTopology (sp4)) := propLogic17 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact75 fact70 h169
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h170 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h164 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic63 (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact75 fact86 fact87 h170
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h172 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h171 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic30 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact74 fact87 h172
  exact h171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h174 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h173 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) fact79 h174
  exact h173
private theorem fact91 : TopologicalSpace.NoetherianSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.noetherian))
private theorem fact92 : ¬(Finite (sp4)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp4)) := by
  have h179 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.KCSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.KCSpace (sp4) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp4))
  have h176 : ¬(TopologyByExample.KCSpace (sp4)) := propLogic10 (Finite (sp4)) (TopologyByExample.KCSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact91 fact92 h179
  exact h176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(T2Space (sp4)) := by
  have h180 : (T2Space (sp4)) → (TopologyByExample.KCSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp4))
  have h175 : ¬(T2Space (sp4)) := propLogic4 (TopologyByExample.KCSpace (sp4)) (T2Space (sp4)) fact93 h180
  exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : CompactSpace (sp4) := by
  have h182 : (TopologicalSpace.NoetherianSpace (sp4)) → (CompactSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp4))
  have h181 : CompactSpace (sp4) := propLogic1 (CompactSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact91 h182
  exact h181
private theorem fact96 : PreirreducibleSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologyByExample.StronglyConnectedSpace (sp4) := by
  have h186 : (PreirreducibleSpace (sp4)) → (TopologyByExample.StronglyConnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : PreirreducibleSpace (sp4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp4))
  have h184 : TopologyByExample.StronglyConnectedSpace (sp4) := propLogic0 (PreirreducibleSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact96 h186
  exact h184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : PreconnectedSpace (sp4) := by
  have h187 : (TopologyByExample.StronglyConnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h183 : PreconnectedSpace (sp4) := propLogic1 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact97 h187
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h189 : (CompactSpace (sp4)) → (TopologicalSpace.MetrizableSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : CompactSpace (sp4) := h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h188 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic62 (CompactSpace (sp4)) (DiscreteTopology (sp4)) (TopologicalSpace.MetrizableSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact95 fact75 fact87 h189
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h191 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp3))
  have h190 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic10 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared02.fact168 Shared02.fact157 h191
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h193 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h192 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact100 h193
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h195 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h194 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) Shared02.fact173 h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h197 : (Countable (sp3)) → (¬(DiscreteTopology (sp3))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : Countable (sp3) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)))
  have h196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic30 (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) Shared02.fact158 Shared02.fact171 h197
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h199 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) fact100 h199
  exact h198
private theorem fact105 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact107 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact108 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact110 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem fact111 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem fact112 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem fact113 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem fact114 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact115 : FrechetUrysohnSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MetricFan)))
private theorem fact116 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem fact117 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan) :=
  propLogic45 _ _ _ _ _ fact111 fact113 fact115 fact116 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact118 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic81 _ _ _ fact117 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact120 : T1Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact121 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic44 _ _ _ fact111 fact120 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nontrivial (CofiniteTopology ℕ) := by
  have h230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h230
  have h229 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h230
    exact (inferInstance))
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty TopologyByExample.MetricFan := by
  have h232 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h232
private theorem fact124 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h231 : Nontrivial (CofiniteTopology ℕ) := condition122
  have _h233 : Nonempty TopologyByExample.MetricFan := condition123
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 fact121 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact125 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (CofiniteTopology ℕ) := by
  have h240 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h240
  have h239 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h240
    exact (inferInstance))
  exact h239
private theorem fact127 : ¬(PreconnectedSpace (sp6)) :=
  have _h241 : Nonempty (CofiniteTopology ℕ) := condition126
  have _h242 : Nonempty TopologyByExample.MetricFan := condition123
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact127 fact128 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact130 : ¬(DiscreteTopology (sp6)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact131 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact127 fact130 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact132 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact133 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic14 _ _ _ Shared00.fact118 fact132 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact134 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic11 _ _ fact110 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact135 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic83 _ _ _ fact134 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact136 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.MetricFan :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.MetricFan)))
private theorem fact137 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h262 : Nontrivial (CofiniteTopology ℕ) := condition122
  have _h263 : Nonempty TopologyByExample.MetricFan := condition123
  propLogic92 _ _ _ _ Shared00.fact111 fact121 fact136 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact138 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact139 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic83 _ _ _ fact138 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact140 : Countable TopologyByExample.MetricFan := inferInstance
private theorem fact141 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic44 _ _ _ fact140 fact114 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact142 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic186 _ _ _ _ _ _ _ Shared00.fact106 fact141 fact111 fact142 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact144 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact146 : T1Space (sp6) :=
  propLogic85 _ _ _ Shared00.fact98 fact120 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact147 : ¬(T2Space (sp6)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact148 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact149 : ¬(CompactSpace (sp6)) :=
  propLogic83 _ _ _ fact148 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact150 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact151 : ¬(Finite (sp6)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact152 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact153 : T0Space (sp6) :=
  propLogic85 _ _ _ Shared00.fact99 fact152 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact154 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h299 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h298 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact154 h299
    exact h298
private theorem fact156 : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
private theorem fact157 : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
private theorem fact158 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact159 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic141 _ _ _ fact157 fact158 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := by
  have h302 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
  exact h302
private theorem fact161 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  have _h303 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition160
  propLogic52 _ _ _ _ _ fact155 fact156 fact157 fact159 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact162 : ¬(TopologyByExample.RigidSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact163 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ fact162 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact164 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact165 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
private theorem fact166 : ¬(Countable TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact167 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic17 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact168 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact169 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact168 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact170 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact167 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact171 : TopologyByExample.OpenOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact172 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ _ fact156 fact171 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact173 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact174 : T0Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact175 : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact176 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic20 _ _ _ _ fact172 fact174 fact175 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact177 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact176 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact178 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic99 _ _ _ Shared00.fact245 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact179 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic107 _ _ _ fact161 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact180 : TotallySeparatedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ _ fact156 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact181 : TotallyDisconnectedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h342 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h342
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h343 : Nontrivial TopologyByExample.RealProjectivePlane := condition182
  have _h344 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition160
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact230 fact181 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact184 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h350 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h350
private theorem fact186 : ¬(PreconnectedSpace (sp2)) :=
  have _h351 : Nonempty TopologyByExample.RealProjectivePlane := condition185
  have _h352 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition160
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact187 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ Shared00.fact247 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact188 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact186 fact187 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact189 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ fact175 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact190 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact186 fact189 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact191 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic47 _ _ _ Shared00.fact234 fact164 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact192 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact240 fact171 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact193 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h366 : Nontrivial TopologyByExample.RealProjectivePlane := condition182
  have _h367 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition160
  propLogic92 _ _ _ _ Shared00.fact230 fact181 Shared00.fact237 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact194 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact239 fact172 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact195 : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
private theorem fact196 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact197 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact198 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic187 _ _ _ fact195 fact197 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact199 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic53 _ _ fact198 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h1 := h1))
private theorem fact200 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic47 _ _ _ Shared00.fact231 fact199 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact202 : T1Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact244 fact173 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact203 : T2Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact243 fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact204 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact205 : ¬(CompactSpace (sp2)) :=
  propLogic110 _ _ _ fact204 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact206 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
private theorem fact207 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact208 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic110 _ _ _ fact207 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact209 : ¬(Finite TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact210 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ fact209 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact211 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact242 fact174 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := by
  have h400 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h400
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h401 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition212
  propLogic55 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact214 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  have _h405 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition212
  propLogic54 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact215 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp7)))
private theorem fact216 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  have _h409 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition212
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact217 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  have _h412 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition212
  propLogic56 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact218 : T2Space TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.t2Space
private theorem fact219 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
private theorem fact220 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic96 _ _ _ fact218 fact219 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact221 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
private theorem fact222 : TopologyByExample.BihomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact223 : TopologyByExample.HomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact224 : TopologyByExample.HomogeneousSpace (sp7) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact225 : TopologyByExample.BihomogeneousSpace (sp7) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact226 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
private theorem fact227 : T1Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact228 : T0Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact229 : TotallySeparatedSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic7 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact230 : TotallySeparatedSpace (sp7) :=
  propLogic33 _ _ fact229 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact231 : TopologyByExample.StronglyTwoHomogeneousSpace (sp7) :=
  propLogic7 _ _ _ fact230 fact224 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp7)))
private theorem fact232 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  have _h435 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition212
  propLogic57 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact233 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp7)))
private theorem fact234 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp7)))
private theorem fact235 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition236 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := by
  have h444 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h444
private theorem fact237 : ¬(Subsingleton TopologyByExample.NaturalsSupercontinuumPower) :=
  have _h445 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := condition236
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact238 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic18 _ _ _ fact221 fact237 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact239 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic24 _ _ fact238 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact240 : ZeroDimensionalSpace (sp7) :=
  propLogic33 _ _ fact226 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact241 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic7 _ _ _ fact240 fact234 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp7)))
private theorem fact242 : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) := TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
private theorem fact243 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic17 _ _ _ fact218 fact242 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact244 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic35 _ _ fact243 («conditional_rule.countable-power-separable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact245 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic53 _ _ fact244 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7)) (h1 := h1))
private theorem fact246 : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) :=
  propLogic144 _ _ fact221 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact247 : T1Space (sp7) :=
  propLogic33 _ _ fact227 («conditional_rule.countable-power-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact248 : T2Space (sp7) :=
  propLogic33 _ _ fact218 («conditional_rule.countable-power-t2» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact249 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
private theorem fact250 : ¬(CompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact251 : ¬(CompactSpace (sp7)) :=
  propLogic35 _ _ fact250 («conditional_rule.countable-power-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact252 : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
private theorem fact253 : ¬(SecondCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact254 : ¬(IndiscreteTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact255 : ¬(PreconnectedSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic3 _ _ _ fact226 fact254 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact256 : ¬(PreconnectedSpace (sp7)) :=
  propLogic35 _ _ fact255 («conditional_rule.countable-power-connected» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact257 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact258 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic35 _ _ fact257 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact259 : ¬(DiscreteTopology (sp7)) :=
  propLogic34 _ _ fact237 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact260 : ¬(SecondCountableTopology (sp7)) :=
  propLogic35 _ _ fact253 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact261 : ¬(Finite (sp7)) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact262 : T0Space (sp7) :=
  propLogic33 _ _ fact228 («conditional_rule.countable-power-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact263 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic99 _ _ _ Shared03.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact264 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic41 _ _ Shared03.fact289 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (ℕ)))
private theorem fact265 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ fact264 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact266 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic41 _ _ Shared03.fact286 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (ℕ)))
private theorem fact267 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ fact266 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact268 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic41 _ _ Shared03.fact275 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ fact268 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact270 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic41 _ _ Shared03.fact295 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (ℕ)))
private theorem fact271 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ fact270 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact272 : CompactSpace (OnePoint ℕ) :=
  propLogic42 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact273 : TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ) :=
  propLogic9 _ _ _ fact272 Shared00.fact226 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nontrivial TopologyByExample.FourPointCrown := by
  have h512 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h512
private theorem fact275 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h513 : Nontrivial TopologyByExample.FourPointCrown := condition274
  have _h514 : Nonempty (OnePoint ℕ) := condition48
  propLogic108 _ _ _ _ _ Shared03.fact134 fact46 Shared03.fact128 fact273 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact276 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h517 : Nontrivial TopologyByExample.FourPointCrown := condition274
  have _h518 : Nonempty (OnePoint ℕ) := condition48
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 fact46 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact277 : T0Space (sp8) :=
  propLogic102 _ _ _ Shared03.fact129 Shared00.fact220 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact278 : ¬(T1Space (sp8)) :=
  propLogic101 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact279 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ _ fact277 fact278 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition280 : Nonempty TopologyByExample.FourPointCrown := by
  have h528 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h528
private theorem fact281 : ¬(PreconnectedSpace (sp8)) :=
  have _h529 : Nonempty TopologyByExample.FourPointCrown := condition280
  have _h530 : Nonempty (OnePoint ℕ) := condition48
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact282 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact283 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact281 fact282 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact284 : ¬(DiscreteTopology (sp8)) :=
  propLogic101 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact285 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact281 fact284 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact286 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ) :=
  propLogic1 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (ℕ)))
private theorem fact287 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic47 _ _ _ Shared03.fact141 fact286 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact288 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact145 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact289 : TopologyByExample.AlmostDiscreteSpace (OnePoint ℕ) :=
  propLogic188 _ _ _ Shared03.fact273 Shared03.fact274 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact290 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ) :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint ℕ)))
private theorem fact291 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h550 : Nontrivial TopologyByExample.FourPointCrown := condition274
  have _h551 : Nonempty (OnePoint ℕ) := condition48
  propLogic92 _ _ _ _ Shared03.fact134 fact46 fact290 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact292 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact149 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact293 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic175 _ _ _ _ _ _ _ Shared03.fact148 fact60 Shared03.fact147 Shared03.fact139 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact294 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact296 : ¬(T2Space (sp8)) :=
  propLogic101 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact297 : CompactSpace (sp8) :=
  propLogic102 _ _ _ Shared03.fact127 fact272 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact298 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact299 : ¬(Finite (OnePoint ℕ)) :=
  propLogic43 _ _ Shared03.fact274 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact300 : ¬(Finite (sp8)) :=
  propLogic110 _ _ _ fact299 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact301 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact302 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact303 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact304 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact305 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact306 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h582 : Nontrivial (CofiniteTopology ℕ) := condition122
  have _h583 : Nonempty (OnePoint ℕ) := condition48
  propLogic82 _ _ _ _ _ Shared00.fact111 fact46 Shared00.fact104 fact273 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact307 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h586 : Nontrivial (CofiniteTopology ℕ) := condition122
  have _h587 : Nonempty (OnePoint ℕ) := condition48
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 fact46 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact308 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact309 : ¬(PreconnectedSpace (sp9)) :=
  have _h593 : Nonempty (CofiniteTopology ℕ) := condition126
  have _h594 : Nonempty (OnePoint ℕ) := condition48
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact310 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact311 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact309 fact310 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact312 : ¬(DiscreteTopology (sp9)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact313 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic91 _ _ _ fact309 fact312 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact314 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic14 _ _ _ Shared00.fact118 fact286 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact315 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ)) :=
  propLogic10 _ _ _ Shared00.fact218 Shared00.fact213 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact316 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic83 _ _ _ fact315 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact317 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h610 : Nontrivial (CofiniteTopology ℕ) := condition122
  have _h611 : Nonempty (OnePoint ℕ) := condition48
  propLogic92 _ _ _ _ Shared00.fact111 fact46 fact290 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact318 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ)) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (OnePoint ℕ)))
private theorem fact319 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic83 _ _ _ fact318 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact320 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic186 _ _ _ _ _ _ _ Shared00.fact106 fact60 Shared00.fact218 Shared00.fact213 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact321 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact323 : T1Space (sp9) :=
  propLogic85 _ _ _ Shared00.fact98 Shared00.fact224 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact324 : ¬(T2Space (sp9)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact325 : CompactSpace (sp9) :=
  propLogic85 _ _ _ Shared00.fact103 fact272 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact326 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact327 : ¬(Finite (sp9)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact328 : T0Space (sp9) :=
  propLogic85 _ _ _ Shared00.fact99 Shared00.fact220 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h636 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp4)))
  have h635 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic43 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp4)) fact71 h636
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h638 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp4)))
  have h637 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp4)) fact73 h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h640 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp4)))
  have h639 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic26 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) fact76 h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h642 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp4)))
  have h641 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic43 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp4)) fact70 h642
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h644 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp4)))
  have h643 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic43 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact72 h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h646 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp4)))
  have h645 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic26 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp4)) fact77 h646
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : Countable (sp1) := by
  have h650 : ((Countable (sp1)) ↔ (Countable (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable (sp4)))
  have h649 : Countable (sp1) := propLogic26 (Countable (sp1)) (Countable (sp4)) fact74 h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : BaireSpace (sp1) := by
  have h652 : (((BaireSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp1))))
  have h651 : BaireSpace (sp1) := propLogic42 (BaireSpace (sp1)) h652
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(AlexandrovDiscrete (sp4)) := by
  have h655 : (AlexandrovDiscrete (sp4)) → (T1Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : AlexandrovDiscrete (sp4) := h1
    let : T1Space (sp4) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h654 : ¬(AlexandrovDiscrete (sp4)) := propLogic3 (AlexandrovDiscrete (sp4)) (DiscreteTopology (sp4)) (T1Space (sp4)) fact85 fact87 h655
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(AlexandrovDiscrete (sp1)) := by
  have h656 : (((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp4)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp4))))
  have h653 : ¬(AlexandrovDiscrete (sp1)) := propLogic41 (AlexandrovDiscrete (sp1)) (AlexandrovDiscrete (sp4)) fact337 h656
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h657 : (Countable (sp1)) → (BaireSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (AlexandrovDiscrete (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp1))
  have h648 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic179 (AlexandrovDiscrete (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact335 fact336 fact338 h657
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h658 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h647 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact339 h658
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : T0Space (sp1) := by
  have h661 : ((T0Space (sp1)) ↔ (T0Space (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space (sp4)))
  have h660 : T0Space (sp1) := propLogic26 (T0Space (sp1)) (T0Space (sp4)) fact86 h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : TopologicalSpace.NoetherianSpace (sp1) := by
  have h664 : ((TopologicalSpace.NoetherianSpace (sp1)) ↔ (TopologicalSpace.NoetherianSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp1)) ↔ (TopologicalSpace.NoetherianSpace (sp4)))
  have h663 : TopologicalSpace.NoetherianSpace (sp1) := propLogic26 (TopologicalSpace.NoetherianSpace (sp1)) (TopologicalSpace.NoetherianSpace (sp4)) fact91 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(Finite (sp1)) := by
  have h666 : ((Finite (sp1)) ↔ (Finite (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite (sp4)))
  have h665 : ¬(Finite (sp1)) := propLogic43 (Finite (sp1)) (Finite (sp4)) fact92 h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(T1Space (sp1)) := by
  have h667 : (Countable (sp1)) → (T1Space (sp1)) → (TopologicalSpace.NoetherianSpace (sp1)) → (BaireSpace (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3 h4
    let : Countable (sp1) := h1
    let : T1Space (sp1) := h2
    let : TopologicalSpace.NoetherianSpace (sp1) := h3
    let : BaireSpace (sp1) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp1))
  have h662 : ¬(T1Space (sp1)) := propLogic189 (BaireSpace (sp1)) (Countable (sp1)) (Finite (sp1)) (TopologicalSpace.NoetherianSpace (sp1)) (T1Space (sp1)) fact335 fact342 fact336 fact343 h667
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h668 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h659 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact341 fact344 h668
  exact h659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h670 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h669 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact345 h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h673 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h672 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h673
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : 3 ≤ Cardinal.mk (sp1) := by
  have h676 : (((Subsingleton (sp4)) ∨ (3 ≤ Cardinal.mk (sp1))) ∧ ((4 ≤ Cardinal.mk (sp1)) → (3 ≤ Cardinal.mk (sp4))) ∧ ((3 ≤ Cardinal.mk (sp4)) → (4 ≤ Cardinal.mk (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton (sp4)) ∨ (3 ≤ Cardinal.mk (sp1))) ∧ ((4 ≤ Cardinal.mk (sp1)) → (3 ≤ Cardinal.mk (sp4))) ∧ ((3 ≤ Cardinal.mk (sp4)) → (4 ≤ Cardinal.mk (sp1))))
  have h675 : 3 ≤ Cardinal.mk (sp1) := propLogic180 (4 ≤ Cardinal.mk (sp1)) (3 ≤ Cardinal.mk (sp1)) (3 ≤ Cardinal.mk (sp4)) (Subsingleton (sp4)) fact83 h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(Subsingleton (sp1)) := by
  have h677 : (3 ≤ Cardinal.mk (sp1)) → (¬(Subsingleton (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (sp1)))
  have h674 : ¬(Subsingleton (sp1)) := propLogic11 (3 ≤ Cardinal.mk (sp1)) (Subsingleton (sp1)) fact348 h677
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h678 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h671 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact347 fact349 h678
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h680 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp4)))
  have h679 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) fact81 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h682 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h681 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact339 h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (sp4)) := by
  have h687 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.ScatteredSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.ScatteredSpace (sp4) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp4))
  have h686 : ¬(TopologyByExample.ScatteredSpace (sp4)) := propLogic46 (Finite (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) (TopologyByExample.ScatteredSpace (sp4)) fact91 fact92 h687
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h688 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp4)))
  have h685 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic43 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace (sp4)) fact353 h688
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(DiscreteTopology (sp1)) := by
  have h689 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h684 : ¬(DiscreteTopology (sp1)) := propLogic2 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact354 h689
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h690 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h683 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic30 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact335 fact355 h690
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : CompactSpace (sp1) := by
  have h694 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace (sp4)))
  have h693 : CompactSpace (sp1) := propLogic26 (CompactSpace (sp1)) (CompactSpace (sp4)) fact95 h694
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(T2Space (sp1)) := by
  have h695 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h692 : ¬(T2Space (sp1)) := propLogic156 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact357 fact335 fact354 h695
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h696 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h691 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact341 fact358 h696
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : TopologyByExample.PathPreconnectedSpace (sp1) := by
  have h699 : (((TopologyByExample.PathPreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp1))))
  have h698 : TopologyByExample.PathPreconnectedSpace (sp1) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp1)) h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : PreconnectedSpace (sp1) := by
  have h700 : (TopologyByExample.PathPreconnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h697 : PreconnectedSpace (sp1) := propLogic1 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) fact360 h700
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h702 : (TopologicalSpace.MetrizableSpace (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp1))
  have h701 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp1)) (T2Space (sp1)) fact358 h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h704 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp3)))
  have h703 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic43 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp3)) Shared02.fact181 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h706 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp3)))
  have h705 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) Shared02.fact174 h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h708 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp3)))
  have h707 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic26 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp3)) Shared02.fact169 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h710 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp3)))
  have h709 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic43 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) Shared02.fact157 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h712 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp3)))
  have h711 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic26 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) Shared02.fact170 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h714 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp3)))
  have h713 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic26 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) Shared02.fact164 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : Countable (sp0) := by
  have h718 : ((Countable (sp0)) ↔ (Countable (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp3)))
  have h717 : Countable (sp0) := propLogic26 (Countable (sp0)) (Countable (sp3)) Shared02.fact158 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : BaireSpace (sp0) := by
  have h720 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h719 : BaireSpace (sp0) := propLogic42 (BaireSpace (sp0)) h720
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(AlexandrovDiscrete (sp3)) := by
  have h723 : (AlexandrovDiscrete (sp3)) → (T1Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : AlexandrovDiscrete (sp3) := h1
    let : T1Space (sp3) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h722 : ¬(AlexandrovDiscrete (sp3)) := propLogic3 (AlexandrovDiscrete (sp3)) (DiscreteTopology (sp3)) (T1Space (sp3)) Shared02.fact159 Shared02.fact171 h723
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(AlexandrovDiscrete (sp0)) := by
  have h724 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp3)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp3))))
  have h721 : ¬(AlexandrovDiscrete (sp0)) := propLogic41 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp3)) fact371 h724
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h725 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h716 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic179 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact369 fact370 fact372 h725
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h726 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h715 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact373 h726
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : T0Space (sp0) := by
  have h729 : ((T0Space (sp0)) ↔ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp3)))
  have h728 : T0Space (sp0) := propLogic26 (T0Space (sp0)) (T0Space (sp3)) Shared02.fact182 h729
  exact h728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : TopologicalSpace.NoetherianSpace (sp0) := by
  have h732 : ((TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp3)))
  have h731 : TopologicalSpace.NoetherianSpace (sp0) := propLogic26 (TopologicalSpace.NoetherianSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp3)) Shared02.fact160 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(Finite (sp0)) := by
  have h734 : ((Finite (sp0)) ↔ (Finite (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp3)))
  have h733 : ¬(Finite (sp0)) := propLogic43 (Finite (sp0)) (Finite (sp3)) Shared02.fact161 h734
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(T1Space (sp0)) := by
  have h735 : (Countable (sp0)) → (T1Space (sp0)) → (TopologicalSpace.NoetherianSpace (sp0)) → (BaireSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : T1Space (sp0) := h2
    let : TopologicalSpace.NoetherianSpace (sp0) := h3
    let : BaireSpace (sp0) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp0))
  have h730 : ¬(T1Space (sp0)) := propLogic189 (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) (T1Space (sp0)) fact369 fact376 fact370 fact377 h735
  exact h730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h736 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h727 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact375 fact378 h736
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h738 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h737 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact379 h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h741 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h740 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h741
  exact h740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : 3 ≤ Cardinal.mk (sp0) := by
  have h744 : (((Subsingleton (sp3)) ∨ (3 ≤ Cardinal.mk (sp0))) ∧ ((4 ≤ Cardinal.mk (sp0)) → (3 ≤ Cardinal.mk (sp3))) ∧ ((3 ≤ Cardinal.mk (sp3)) → (4 ≤ Cardinal.mk (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton (sp3)) ∨ (3 ≤ Cardinal.mk (sp0))) ∧ ((4 ≤ Cardinal.mk (sp0)) → (3 ≤ Cardinal.mk (sp3))) ∧ ((3 ≤ Cardinal.mk (sp3)) → (4 ≤ Cardinal.mk (sp0))))
  have h743 : 3 ≤ Cardinal.mk (sp0) := propLogic180 (4 ≤ Cardinal.mk (sp0)) (3 ≤ Cardinal.mk (sp0)) (3 ≤ Cardinal.mk (sp3)) (Subsingleton (sp3)) Shared02.fact176 h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(Subsingleton (sp0)) := by
  have h745 : (3 ≤ Cardinal.mk (sp0)) → (¬(Subsingleton (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (sp0)))
  have h742 : ¬(Subsingleton (sp0)) := propLogic11 (3 ≤ Cardinal.mk (sp0)) (Subsingleton (sp0)) fact382 h745
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h746 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h739 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact381 fact383 h746
  exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h748 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp3)))
  have h747 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) fact102 h748
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h750 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h749 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact373 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h755 : (TopologicalSpace.NoetherianSpace (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp3) := h1
    let : TopologyByExample.ScatteredSpace (sp3) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp3))
  have h754 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic46 (Finite (sp3)) (TopologicalSpace.NoetherianSpace (sp3)) (TopologyByExample.ScatteredSpace (sp3)) Shared02.fact160 Shared02.fact161 h755
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h756 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp3)))
  have h753 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic43 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp3)) fact387 h756
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(DiscreteTopology (sp0)) := by
  have h757 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h752 : ¬(DiscreteTopology (sp0)) := propLogic2 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact388 h757
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h758 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h751 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic30 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact369 fact389 h758
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : CompactSpace (sp0) := by
  have h762 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp3)))
  have h761 : CompactSpace (sp0) := propLogic26 (CompactSpace (sp0)) (CompactSpace (sp3)) Shared02.fact163 h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(T2Space (sp0)) := by
  have h763 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h760 : ¬(T2Space (sp0)) := propLogic156 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact391 fact369 fact388 h763
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h764 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h759 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact375 fact392 h764
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h767 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h766 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp0)) h767
  exact h766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : PreconnectedSpace (sp0) := by
  have h768 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h765 : PreconnectedSpace (sp0) := propLogic1 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact394 h768
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h770 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h769 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact392 h770
  exact h769
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact8, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact20, fact10, fact19, fact22, fact24, fact25, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact10) (dec_false fact19) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact9, realises7⟩
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared03.fact172, Shared03.fact193, Shared03.fact194, Shared03.fact173, Shared03.fact205, Shared03.fact180, fact29, fact30, fact31, fact32, Shared03.fact198, Shared03.fact202, Shared03.fact200, Shared03.fact203, Shared03.fact192, fact33, Shared03.fact184, Shared03.fact179, Shared03.fact176, Shared03.fact183, Shared03.fact201, Shared03.fact197, Shared03.fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared03.fact172) (dec_true Shared03.fact193) (dec_true Shared03.fact194) (dec_true Shared03.fact173) (dec_true Shared03.fact205) (dec_true Shared03.fact180) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false Shared03.fact198) (dec_false Shared03.fact202) (dec_true Shared03.fact200) (dec_false Shared03.fact203) (dec_false Shared03.fact192) (dec_false fact33) (dec_true Shared03.fact184) (dec_true Shared03.fact179) (dec_false Shared03.fact176) (dec_true Shared03.fact183) (dec_true Shared03.fact201) (dec_false Shared03.fact197) (dec_false Shared03.fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared03.fact204, realises51⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared01.fact191, Shared01.fact203, Shared01.fact200, Shared01.fact192, Shared01.fact216, Shared01.fact196, fact36, fact35, fact37, fact38, Shared01.fact204, Shared01.fact208, Shared01.fact205, Shared01.fact212, Shared01.fact199, fact34, Shared01.fact215, Shared01.fact214, Shared01.fact195, fact39, Shared01.fact207, Shared01.fact198, Shared01.fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared01.fact191) (dec_true Shared01.fact203) (dec_true Shared01.fact200) (dec_true Shared01.fact192) (dec_true Shared01.fact216) (dec_true Shared01.fact196) (dec_true fact36) (dec_true fact35) (dec_true fact37) (dec_true fact38) (dec_true Shared01.fact204) (dec_true Shared01.fact208) (dec_true Shared01.fact205) (dec_true Shared01.fact212) (dec_true Shared01.fact199) (dec_true fact34) (dec_true Shared01.fact215) (dec_true Shared01.fact214) (dec_true Shared01.fact195) (dec_true fact39) (dec_true Shared01.fact207) (dec_true Shared01.fact198) (dec_true Shared01.fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared01.fact213, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact41, fact42, fact43, fact44, fact45, fact40, fact50, fact51, fact52, fact55, fact56, fact57, fact58, fact59, fact61, fact63, fact64, fact65, fact66, fact53, fact67, fact54, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact40) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_false fact53) (dec_true fact67) (dec_false fact54) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact69, realises59⟩
-- 00100110011100001011000: incidence-nonabelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨fact71, fact73, fact76, fact70, fact72, fact77, fact78, fact79, fact80, fact75, fact81, fact82, fact84, fact88, fact89, fact90, fact85, fact94, fact95, fact98, fact99, fact87, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false fact71) (dec_false fact73) (dec_true fact76) (dec_false fact70) (dec_false fact72) (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_true fact75) (dec_true fact81) (dec_true fact82) (dec_false fact84) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact85) (dec_false fact94) (dec_true fact95) (dec_true fact98) (dec_false fact99) (dec_false fact87) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, fact86, realises82⟩
-- 00101110011100001011000: incidence-nonabelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) := ⟨Shared02.fact181, Shared02.fact174, Shared02.fact169, Shared02.fact157, Shared02.fact170, Shared02.fact164, Shared02.fact173, fact100, fact101, Shared02.fact168, fact102, Shared02.fact180, Shared02.fact177, Shared02.fact183, fact103, fact104, Shared02.fact159, Shared02.fact184, Shared02.fact163, Shared02.fact167, Shared02.fact179, Shared02.fact171, Shared02.fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) = (fun i ↦ (855668 : Nat).testBit i.val) :=
  Core.mk_realises 855668 (dec_false Shared02.fact181) (dec_false Shared02.fact174) (dec_true Shared02.fact169) (dec_false Shared02.fact157) (dec_true Shared02.fact170) (dec_true Shared02.fact164) (dec_true Shared02.fact173) (dec_false fact100) (dec_false fact101) (dec_true Shared02.fact168) (dec_true fact102) (dec_true Shared02.fact180) (dec_false Shared02.fact177) (dec_false Shared02.fact183) (dec_false fact103) (dec_false fact104) (dec_true Shared02.fact159) (dec_false Shared02.fact184) (dec_true Shared02.fact163) (dec_true Shared02.fact167) (dec_false Shared02.fact179) (dec_false Shared02.fact171) (dec_false Shared02.fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855668 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic), inferInstance, Shared02.fact182, realises83⟩
-- 00000000001010001000000: sum(cofinite-naturals, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact105, fact106, fact107, fact108, fact109, fact118, fact124, fact125, fact129, fact131, fact133, fact135, fact137, fact139, fact143, fact145, fact146, fact147, fact149, fact127, fact150, fact130, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (70656 : Nat).testBit i.val) :=
  Core.mk_realises 70656 (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact118) (dec_false fact124) (dec_false fact125) (dec_false fact129) (dec_false fact131) (dec_true fact133) (dec_false fact135) (dec_true fact137) (dec_false fact139) (dec_false fact143) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact149) (dec_false fact127) (dec_false fact150) (dec_false fact130) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70656 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact153, realises101⟩
-- 00000000001111101100000: sum(real-projective-plane, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact163, fact169, fact170, fact177, fact178, fact179, fact183, fact184, fact188, fact190, fact191, fact192, fact193, fact194, fact200, fact201, fact202, fact203, fact205, fact186, fact208, fact189, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (228352 : Nat).testBit i.val) :=
  Core.mk_realises 228352 (dec_false fact163) (dec_false fact169) (dec_false fact170) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact183) (dec_false fact184) (dec_false fact188) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact205) (dec_false fact186) (dec_false fact208) (dec_false fact189) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (228352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, fact211, realises118⟩
-- 00000011101101111100000: countable-power(naturals-supercontinuum-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T1Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T2Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(CompactSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(Finite (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) := ⟨fact213, fact215, fact214, fact216, fact217, fact220, fact224, fact225, fact231, fact232, fact233, fact234, fact239, fact241, fact245, fact246, fact247, fact248, fact251, fact256, fact258, fact259, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)) = (fun i ↦ (257472 : Nat).testBit i.val) :=
  Core.mk_realises 257472 (dec_false fact213) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact220) (dec_true fact224) (dec_true fact225) (dec_true fact231) (dec_false fact232) (dec_true fact233) (dec_true fact234) (dec_false fact239) (dec_true fact241) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_false fact251) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257472 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.NaturalsSupercontinuumPower)), inferInstance, fact262, realises123⟩
-- 00000100001010000010000: sum(four-point-crown, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) := ⟨fact263, fact265, fact267, fact269, fact271, fact275, fact276, fact279, fact283, fact285, fact287, fact288, fact291, fact292, fact293, fact295, fact278, fact296, fact297, fact281, fact298, fact284, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)) = (fun i ↦ (267296 : Nat).testBit i.val) :=
  Core.mk_realises 267296 (dec_false fact263) (dec_false fact265) (dec_false fact267) (dec_false fact269) (dec_false fact271) (dec_true fact275) (dec_false fact276) (dec_false fact279) (dec_false fact283) (dec_false fact285) (dec_true fact287) (dec_false fact288) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact278) (dec_false fact296) (dec_true fact297) (dec_false fact281) (dec_false fact298) (dec_false fact284) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)), inferInstance, fact277, realises144⟩
-- 00000100001010001010000: sum(cofinite-naturals, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact311, fact313, fact314, fact316, fact317, fact319, fact320, fact322, fact323, fact324, fact325, fact309, fact326, fact312, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)) = (fun i ↦ (332832 : Nat).testBit i.val) :=
  Core.mk_realises 332832 (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact311) (dec_false fact313) (dec_true fact314) (dec_false fact316) (dec_true fact317) (dec_false fact319) (dec_false fact320) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_true fact325) (dec_false fact309) (dec_false fact326) (dec_false fact312) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (332832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)), inferInstance, fact328, realises146⟩
-- 00100100001010000011000: closed-extension(incidence-nonabelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact340, fact345, fact346, fact350, fact351, fact339, fact347, fact352, fact356, fact359, fact344, fact358, fact357, fact361, fact362, fact355, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) = (fun i ↦ (791588 : Nat).testBit i.val) :=
  Core.mk_realises 791588 (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact340) (dec_false fact345) (dec_false fact346) (dec_false fact350) (dec_true fact351) (dec_false fact339) (dec_true fact347) (dec_false fact352) (dec_false fact356) (dec_false fact359) (dec_false fact344) (dec_false fact358) (dec_true fact357) (dec_true fact361) (dec_false fact362) (dec_false fact355) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791588 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)), inferInstance, fact341, realises168⟩
-- 00101100001010000011000: closed-extension(incidence-nonabelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) := ⟨fact363, fact364, fact365, fact366, fact367, fact368, fact374, fact379, fact380, fact384, fact385, fact373, fact381, fact386, fact390, fact393, fact378, fact392, fact391, fact395, fact396, fact389, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) = (fun i ↦ (791604 : Nat).testBit i.val) :=
  Core.mk_realises 791604 (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact374) (dec_false fact379) (dec_false fact380) (dec_false fact384) (dec_true fact385) (dec_false fact373) (dec_true fact381) (dec_false fact386) (dec_false fact390) (dec_false fact393) (dec_false fact378) (dec_false fact392) (dec_true fact391) (dec_true fact395) (dec_false fact396) (dec_false fact389) (dec_false fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)), inferInstance, fact375, realises169⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
