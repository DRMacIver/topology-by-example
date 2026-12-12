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
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
import TopologyByExample.Spaces.LexicographicHomogeneous
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.RealProjectivePlane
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
private noncomputable abbrev sp1 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp2 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
private noncomputable abbrev sp3 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
private noncomputable abbrev sp4 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5 := ℕ → (TopologyByExample.NaturalsSupercontinuumPower)
private noncomputable abbrev sp6 := (TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (OnePoint ℕ)
private theorem fact0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic12 _ _ _ Shared00.fact203 Shared00.fact195 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact1 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic13 _ _ fact0 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic149 _ _ _ _ Shared00.fact185 Shared00.fact213 Shared00.fact207 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ Shared00.fact212 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic45 _ _ _ Shared00.fact210 Shared00.fact201 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact7 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact8 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact9 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic14 _ _ Shared00.fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact10 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic1 _ _ Shared00.fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact11 : PreconnectedSpace Unit :=
  propLogic14 _ _ Shared00.fact159 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact12 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact13 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact14 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact15 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic176 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic176 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic176 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact18 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic36 _ _ _ Shared03.fact211 Shared03.fact217 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact19 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic8 _ _ _ fact18 Shared03.fact206 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty (OnePoint ℕ) := by
  have h38 : Nonempty (OnePoint ℕ) := inferInstance
  exact h38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition21 : Nonempty ℕ := by
  have h41 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h41
  have h40 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h41
    exact (inferInstance))
  exact h40
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h39 : Nonempty (OnePoint ℕ) := condition20
  have _h42 : Nonempty ℕ := condition21
  propLogic82 _ _ _ fact19 Shared01.fact142 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic13 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact24 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact23 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h50 : Nonempty (OnePoint ℕ) := condition20
  have _h51 : Nonempty ℕ := condition21
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact26 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic58 _ _ _ Shared03.fact206 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact27 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic79 _ _ _ fact25 fact26 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact28 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact29 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact30 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact31 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact32 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic1 _ _ Shared03.fact208 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic133 _ _ _ _ _ _ _ fact32 Shared01.fact148 Shared03.fact211 Shared03.fact206 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact34 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic45 _ _ _ fact30 fact34 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact36 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic177 _ _ _ Shared03.fact217 Shared03.fact216 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact37 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic177 _ _ _ Shared03.fact219 Shared03.fact215 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact38 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic178 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact39 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic177 _ _ _ Shared03.fact209 Shared03.fact214 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact40 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact41 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic177 _ _ _ Shared03.fact213 Shared03.fact212 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h77 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp3))
  have h76 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic34 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared01.fact194 Shared01.fact189 h77
  exact h76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h79 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact42 h79
  exact h78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h81 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h80 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic1 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) Shared01.fact200 h81
  exact h80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(Subsingleton (sp3)) := by
  have h84 : (Subsingleton (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp3))
  have h83 : ¬(Subsingleton (sp3)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Subsingleton (sp3)) Shared01.fact189 h84
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h85 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared01.fact194 fact45 h85
  exact h82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h87 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h86 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic179 (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared01.fact194 Shared01.fact204 Shared01.fact196 h87
  exact h86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h89 : (Countable (sp3)) → (¬(DiscreteTopology (sp3))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : Countable (sp3) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)))
  have h88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic49 (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) Shared01.fact193 Shared01.fact196 h89
  exact h88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h91 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) fact42 h91
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp3)) := by
  have h94 : (TopologicalSpace.NoetherianSpace (sp3)) → (TopologyByExample.KCSpace (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp3) := h1
    let : TopologyByExample.KCSpace (sp3) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp3))
  have h93 : ¬(TopologyByExample.KCSpace (sp3)) := propLogic34 (Finite (sp3)) (TopologyByExample.KCSpace (sp3)) (TopologicalSpace.NoetherianSpace (sp3)) Shared01.fact190 Shared01.fact197 h94
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(T2Space (sp3)) := by
  have h95 : (T2Space (sp3)) → (TopologyByExample.KCSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T2Space (sp3) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp3))
  have h92 : ¬(T2Space (sp3)) := propLogic7 (TopologyByExample.KCSpace (sp3)) (T2Space (sp3)) fact50 h95
  exact h92
private theorem fact52 : PreirreducibleSpace (sp3) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.StronglyConnectedSpace (sp3) := by
  have h99 : (PreirreducibleSpace (sp3)) → (TopologyByExample.StronglyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp3))
  have h97 : TopologyByExample.StronglyConnectedSpace (sp3) := propLogic1 (PreirreducibleSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact52 h99
  exact h97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : PreconnectedSpace (sp3) := by
  have h100 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (PreconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp3))
  have h96 : PreconnectedSpace (sp3) := propLogic14 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact53 h100
  exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h102 : (CompactSpace (sp3)) → (TopologicalSpace.MetrizableSpace (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : TopologicalSpace.MetrizableSpace (sp3) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h101 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic54 (CompactSpace (sp3)) (DiscreteTopology (sp3)) (TopologicalSpace.MetrizableSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared01.fact191 Shared01.fact194 Shared01.fact196 h102
  exact h101
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  have h105 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h105
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h106 : (TopologyByExample.RigidSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.RigidSpace (sp2) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp2))
  have h103 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.RigidSpace (sp2)) fact56 h106
  exact h103
private theorem fact58 : TopologyByExample.UniquelyHomogeneousSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : TopologyByExample.HomogeneousSpace (sp2) := by
  have h110 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h108 : TopologyByExample.HomogeneousSpace (sp2) := propLogic14 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 h110
  exact h108
private theorem fact60 : ¬(Finite (sp2)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h112 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp2))
  have h107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic34 (Finite (sp2)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact59 fact60 h112
  exact h107
private theorem fact62 : Countable (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.CountableHomeomorphismGroup (sp2) := by
  have h115 : (Countable (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp2))
  have h113 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic28 (Countable (sp2)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact62 fact58 h115
  exact h113
private theorem fact64 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have h117 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h117
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact65 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h120 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.BihomogeneousSpace (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp2))
  have h119 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic34 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact56 h120
  exact h119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h122 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact66 h122
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h124 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp2))
  have h123 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact59 h124
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : TopologyByExample.OpenOrbitsSpace (sp2) := by
  have h126 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h125 : TopologyByExample.OpenOrbitsSpace (sp2) := propLogic1 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact59 h126
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(Subsingleton (sp2)) := by
  have h129 : (Subsingleton (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp2))
  have h128 : ¬(Subsingleton (sp2)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Subsingleton (sp2)) fact56 h129
  exact h128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := by
  have h130 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h127 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact70 h130
  exact h127
private theorem fact72 : T1Space (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : T0Space (sp2) := by
  have h134 : (T1Space (sp2)) → (T0Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp2))
  have h132 : T0Space (sp2) := propLogic14 (T0Space (sp2)) (T1Space (sp2)) fact72 h134
  exact h132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(DiscreteTopology (sp2)) := by
  have h136 : (DiscreteTopology (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : DiscreteTopology (sp2) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (sp2))
  have h135 : ¬(DiscreteTopology (sp2)) := propLogic53 (DiscreteTopology (sp2)) (Finite (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact64 fact60 h136
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h137 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h131 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic179 (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact73 fact74 h137
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h139 : (Countable (sp2)) → (¬(DiscreteTopology (sp2))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)))
  have h138 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic49 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact62 fact74 h139
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h141 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h140 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) fact66 h141
  exact h140
private theorem fact78 : TopologicalSpace.NoetherianSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp2)) := by
  have h145 : (TopologicalSpace.NoetherianSpace (sp2)) → (TopologyByExample.KCSpace (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp2) := h1
    let : TopologyByExample.KCSpace (sp2) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp2))
  have h143 : ¬(TopologyByExample.KCSpace (sp2)) := propLogic34 (Finite (sp2)) (TopologyByExample.KCSpace (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 fact60 h145
  exact h143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(T2Space (sp2)) := by
  have h146 : (T2Space (sp2)) → (TopologyByExample.KCSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T2Space (sp2) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp2))
  have h142 : ¬(T2Space (sp2)) := propLogic7 (TopologyByExample.KCSpace (sp2)) (T2Space (sp2)) fact79 h146
  exact h142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : CompactSpace (sp2) := by
  have h148 : (TopologicalSpace.NoetherianSpace (sp2)) → (CompactSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp2) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp2))
  have h147 : CompactSpace (sp2) := propLogic14 (CompactSpace (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 h148
  exact h147
private theorem fact82 : PreirreducibleSpace (sp2) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : TopologyByExample.StronglyConnectedSpace (sp2) := by
  have h152 : (PreirreducibleSpace (sp2)) → (TopologyByExample.StronglyConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : PreirreducibleSpace (sp2) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp2))
  have h150 : TopologyByExample.StronglyConnectedSpace (sp2) := propLogic1 (PreirreducibleSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact82 h152
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : PreconnectedSpace (sp2) := by
  have h153 : (TopologyByExample.StronglyConnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp2) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h149 : PreconnectedSpace (sp2) := propLogic14 (PreconnectedSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact83 h153
  exact h149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h155 : (CompactSpace (sp2)) → (TopologicalSpace.MetrizableSpace (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : CompactSpace (sp2) := h1
    let : TopologicalSpace.MetrizableSpace (sp2) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h154 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic54 (CompactSpace (sp2)) (DiscreteTopology (sp2)) (TopologicalSpace.MetrizableSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact81 fact58 fact74 h155
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h157 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp2)))
  have h156 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic31 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp2)) fact57 h157
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h159 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp2)))
  have h158 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) fact61 h159
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h161 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp2)))
  have h160 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) fact63 h161
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h163 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp2)))
  have h162 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp2)) fact56 h163
  exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h165 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp2)))
  have h164 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact64 h165
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h167 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp2)))
  have h166 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic33 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp2)) fact65 h167
  exact h166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : Countable (sp0) := by
  have h171 : ((Countable (sp0)) ↔ (Countable (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp2)))
  have h170 : Countable (sp0) := propLogic33 (Countable (sp0)) (Countable (sp2)) fact62 h171
  exact h170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : BaireSpace (sp0) := by
  have h173 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h172 : BaireSpace (sp0) := propLogic26 (BaireSpace (sp0)) h173
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(AlexandrovDiscrete (sp2)) := by
  have h176 : (AlexandrovDiscrete (sp2)) → (T1Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : AlexandrovDiscrete (sp2) := h1
    let : T1Space (sp2) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h175 : ¬(AlexandrovDiscrete (sp2)) := propLogic53 (AlexandrovDiscrete (sp2)) (DiscreteTopology (sp2)) (T1Space (sp2)) fact72 fact74 h176
  exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(AlexandrovDiscrete (sp0)) := by
  have h177 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp2)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp2))))
  have h174 : ¬(AlexandrovDiscrete (sp0)) := propLogic25 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp2)) fact94 h177
  exact h174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h178 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h169 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic172 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact92 fact93 fact95 h178
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h179 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h168 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact96 h179
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : T0Space (sp0) := by
  have h182 : ((T0Space (sp0)) ↔ (T0Space (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp2)))
  have h181 : T0Space (sp0) := propLogic33 (T0Space (sp0)) (T0Space (sp2)) fact73 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologicalSpace.NoetherianSpace (sp0) := by
  have h185 : ((TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp2)))
  have h184 : TopologicalSpace.NoetherianSpace (sp0) := propLogic33 (TopologicalSpace.NoetherianSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 h185
  exact h184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(Finite (sp0)) := by
  have h187 : ((Finite (sp0)) ↔ (Finite (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp2)))
  have h186 : ¬(Finite (sp0)) := propLogic31 (Finite (sp0)) (Finite (sp2)) fact60 h187
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(T1Space (sp0)) := by
  have h188 : (Countable (sp0)) → (T1Space (sp0)) → (TopologicalSpace.NoetherianSpace (sp0)) → (BaireSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : T1Space (sp0) := h2
    let : TopologicalSpace.NoetherianSpace (sp0) := h3
    let : BaireSpace (sp0) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp0))
  have h183 : ¬(T1Space (sp0)) := propLogic175 (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) (T1Space (sp0)) fact92 fact99 fact93 fact100 h188
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h189 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h180 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact98 fact101 h189
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h191 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h190 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact102 h191
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h194 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h193 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h194
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(Subsingleton (sp0)) := by
  have h196 : (Subsingleton (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h195 : ¬(Subsingleton (sp0)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (Subsingleton (sp0)) fact89 h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h197 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h192 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact104 fact105 h197
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h199 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp2)))
  have h198 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) fact68 h199
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h201 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h200 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact96 h201
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(BaireSpace (sp2)) := by
  have h207 : (Countable (sp2)) → (T1Space (sp2)) → (TopologicalSpace.NoetherianSpace (sp2)) → (BaireSpace (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3 h4
    let : Countable (sp2) := h1
    let : T1Space (sp2) := h2
    let : TopologicalSpace.NoetherianSpace (sp2) := h3
    let : BaireSpace (sp2) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp2))
  have h206 : ¬(BaireSpace (sp2)) := propLogic51 (BaireSpace (sp2)) (Countable (sp2)) (Finite (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) (T1Space (sp2)) fact62 fact72 fact78 fact60 h207
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h208 : (TopologyByExample.ScatteredSpace (sp2)) → (BaireSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.ScatteredSpace (sp2) := h1
    exact («conditional_rule.scattered-implies-baire» (X := X) : BaireSpace (sp2))
  have h205 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic7 (BaireSpace (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact109 h208
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h209 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp2)))
  have h204 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic31 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp2)) fact110 h209
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(DiscreteTopology (sp0)) := by
  have h210 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h203 : ¬(DiscreteTopology (sp0)) := propLogic13 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact111 h210
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h211 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h202 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic49 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact92 fact112 h211
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : CompactSpace (sp0) := by
  have h215 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp2)))
  have h214 : CompactSpace (sp0) := propLogic33 (CompactSpace (sp0)) (CompactSpace (sp2)) fact81 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(T2Space (sp0)) := by
  have h216 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h213 : ¬(T2Space (sp0)) := propLogic147 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact114 fact92 fact111 h216
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h217 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact98 fact115 h217
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h220 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h219 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp0)) h220
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : PreconnectedSpace (sp0) := by
  have h221 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h218 : PreconnectedSpace (sp0) := propLogic14 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact117 h221
  exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h223 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h222 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic13 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact115 h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition120 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := by
  have h225 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h225
private theorem fact121 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h226 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition120
  propLogic18 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact122 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h230 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition120
  propLogic10 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact123 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp5)))
private theorem fact124 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h234 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition120
  propLogic0 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact125 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h237 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition120
  propLogic20 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact126 : T2Space TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.t2Space
private theorem fact127 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
private theorem fact128 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic87 _ _ _ fact126 fact127 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact129 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
private theorem fact130 : TopologyByExample.BihomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact131 : TopologyByExample.HomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact132 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact133 : TopologyByExample.BihomogeneousSpace (sp5) :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact134 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
private theorem fact135 : T1Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic14 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact136 : T0Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic14 _ _ fact135 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact137 : TotallySeparatedSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic19 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact138 : TotallySeparatedSpace (sp5) :=
  propLogic4 _ _ fact137 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact139 : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) :=
  propLogic19 _ _ _ fact138 fact132 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp5)))
private theorem fact140 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  have _h260 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition120
  propLogic21 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact141 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic14 _ _ fact132 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp5)))
private theorem fact142 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp5)))
private theorem fact143 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := by
  have h269 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h269
private theorem fact145 : ¬(Subsingleton TopologyByExample.NaturalsSupercontinuumPower) :=
  have _h270 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := condition144
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact146 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic15 _ _ _ fact129 fact145 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact147 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic16 _ _ fact146 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact148 : ZeroDimensionalSpace (sp5) :=
  propLogic4 _ _ fact134 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact149 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic19 _ _ _ fact148 fact142 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp5)))
private theorem fact150 : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) := TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
private theorem fact151 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic8 _ _ _ fact126 fact150 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact152 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic3 _ _ fact151 («conditional_rule.countable-power-separable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact153 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ fact152 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact154 : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) :=
  propLogic116 _ _ fact129 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact155 : T1Space (sp5) :=
  propLogic4 _ _ fact135 («conditional_rule.countable-power-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact156 : T2Space (sp5) :=
  propLogic4 _ _ fact126 («conditional_rule.countable-power-t2» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact157 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
private theorem fact158 : ¬(CompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic13 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact159 : ¬(CompactSpace (sp5)) :=
  propLogic3 _ _ fact158 («conditional_rule.countable-power-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact160 : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
private theorem fact161 : ¬(SecondCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact162 : ¬(IndiscreteTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic13 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact163 : ¬(PreconnectedSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic53 _ _ _ fact134 fact162 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact164 : ¬(PreconnectedSpace (sp5)) :=
  propLogic3 _ _ fact163 («conditional_rule.countable-power-connected» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic3 _ _ fact165 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact167 : ¬(DiscreteTopology (sp5)) :=
  propLogic11 _ _ fact145 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact168 : ¬(SecondCountableTopology (sp5)) :=
  propLogic3 _ _ fact161 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact169 : ¬(Finite (sp5)) :=
  propLogic13 _ _ fact168 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact170 : T0Space (sp5) :=
  propLogic4 _ _ fact136 («conditional_rule.countable-power-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact171 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact172 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact173 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact174 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact175 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact176 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem fact177 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem fact178 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem fact179 : RegularSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem fact180 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact181 : FrechetUrysohnSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MetricFan)))
private theorem fact182 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem fact183 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan) :=
  propLogic37 _ _ _ _ _ fact177 fact179 fact181 fact182 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact184 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic81 _ _ _ fact183 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact185 : T2Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact186 : T1Space TopologyByExample.MetricFan :=
  propLogic14 _ _ fact185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact187 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic36 _ _ _ fact177 fact186 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nontrivial (CofiniteTopology ℕ) := by
  have h344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h344
  have h343 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h344
    exact (inferInstance))
  exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition189 : Nonempty TopologyByExample.MetricFan := by
  have h346 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h346
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h345 : Nontrivial (CofiniteTopology ℕ) := condition188
  have _h347 : Nonempty TopologyByExample.MetricFan := condition189
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact187 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact191 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty (CofiniteTopology ℕ) := by
  have h354 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h354
  have h353 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h354
    exact (inferInstance))
  exact h353
private theorem fact193 : ¬(PreconnectedSpace (sp4)) :=
  have _h355 : Nonempty (CofiniteTopology ℕ) := condition192
  have _h356 : Nonempty TopologyByExample.MetricFan := condition189
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact194 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact195 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact193 fact194 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact196 : ¬(DiscreteTopology (sp4)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact197 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact193 fact196 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact198 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact199 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact117 fact198 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact200 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic69 _ _ fact176 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact201 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ fact200 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact202 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.MetricFan :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.MetricFan)))
private theorem fact203 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h376 : Nontrivial (CofiniteTopology ℕ) := condition188
  have _h377 : Nonempty TopologyByExample.MetricFan := condition189
  propLogic100 _ _ _ _ Shared01.fact112 fact187 fact202 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact204 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact201 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact205 : Countable TopologyByExample.MetricFan := inferInstance
private theorem fact206 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic36 _ _ _ fact205 fact180 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact207 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic13 _ _ fact182 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic180 _ _ _ _ _ _ _ Shared01.fact107 fact206 fact177 fact207 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact209 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact210 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact209 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact211 : T1Space (sp4) :=
  propLogic89 _ _ _ Shared01.fact99 fact186 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact212 : ¬(T2Space (sp4)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact213 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic13 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact214 : ¬(CompactSpace (sp4)) :=
  propLogic84 _ _ _ fact213 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact215 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact216 : ¬(Finite (sp4)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact217 : T0Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact218 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared01.fact100 fact217 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact219 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact220 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact221 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact222 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact223 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact224 : CompactSpace (OnePoint ℕ) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact225 : TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ) :=
  propLogic28 _ _ _ fact224 Shared03.fact219 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (OnePoint ℕ)))
private theorem fact226 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h422 : Nontrivial (CofiniteTopology ℕ) := condition188
  have _h423 : Nonempty (OnePoint ℕ) := condition20
  propLogic98 _ _ _ _ _ Shared01.fact112 fact18 Shared01.fact105 fact225 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact227 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h426 : Nontrivial (CofiniteTopology ℕ) := condition188
  have _h427 : Nonempty (OnePoint ℕ) := condition20
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact18 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact228 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact227 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact229 : ¬(PreconnectedSpace (sp7)) :=
  have _h433 : Nonempty (CofiniteTopology ℕ) := condition192
  have _h434 : Nonempty (OnePoint ℕ) := condition20
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact231 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact229 fact230 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact232 : ¬(DiscreteTopology (sp7)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact233 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact229 fact232 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ) :=
  propLogic14 _ _ Shared01.fact140 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (ℕ)))
private theorem fact235 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic29 _ _ _ Shared01.fact117 fact234 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact236 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ)) :=
  propLogic34 _ _ _ Shared03.fact211 Shared03.fact206 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact237 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic84 _ _ _ fact236 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact238 : TopologyByExample.AlmostDiscreteSpace (OnePoint ℕ) :=
  propLogic181 _ _ _ Shared03.fact203 Shared03.fact204 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact239 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ) :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint ℕ)))
private theorem fact240 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h456 : Nontrivial (CofiniteTopology ℕ) := condition188
  have _h457 : Nonempty (OnePoint ℕ) := condition20
  propLogic100 _ _ _ _ Shared01.fact112 fact18 fact239 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact241 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact242 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic180 _ _ _ _ _ _ _ Shared01.fact107 fact32 Shared03.fact211 Shared03.fact206 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact243 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact244 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact243 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact245 : T1Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact99 Shared03.fact217 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact246 : ¬(T2Space (sp7)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact247 : CompactSpace (sp7) :=
  propLogic89 _ _ _ Shared01.fact104 fact224 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact248 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact249 : ¬(Finite (sp7)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact250 : T0Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact100 Shared03.fact213 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact251 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact252 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic25 _ _ Shared01.fact138 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (ℕ)))
private theorem fact253 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact252 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact254 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic25 _ _ Shared01.fact136 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (ℕ)))
private theorem fact255 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact254 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact256 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic25 _ _ Shared01.fact127 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem fact257 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact256 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic25 _ _ Shared01.fact153 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (ℕ)))
private theorem fact259 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact258 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition260 : Nontrivial TopologyByExample.FourPointCrown := by
  have h498 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h498
private theorem fact261 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h499 : Nontrivial TopologyByExample.FourPointCrown := condition260
  have _h500 : Nonempty (OnePoint ℕ) := condition20
  propLogic103 _ _ _ _ _ Shared03.fact169 fact18 Shared03.fact163 fact225 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h503 : Nontrivial TopologyByExample.FourPointCrown := condition260
  have _h504 : Nonempty (OnePoint ℕ) := condition20
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact263 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared03.fact164 Shared03.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact264 : ¬(T1Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty TopologyByExample.FourPointCrown := by
  have h514 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h514
private theorem fact267 : ¬(PreconnectedSpace (sp6)) :=
  have _h515 : Nonempty TopologyByExample.FourPointCrown := condition266
  have _h516 : Nonempty (OnePoint ℕ) := condition20
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact268 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact269 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact267 fact268 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact270 : ¬(DiscreteTopology (sp6)) :=
  propLogic94 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact271 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact267 fact270 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact272 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact175 fact234 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact273 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact274 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h530 : Nontrivial TopologyByExample.FourPointCrown := condition260
  have _h531 : Nonempty (OnePoint ℕ) := condition20
  propLogic100 _ _ _ _ Shared03.fact169 fact18 fact239 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact275 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact276 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic167 _ _ _ _ _ _ _ Shared03.fact180 fact32 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact277 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact277 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact279 : ¬(T2Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact280 : CompactSpace (sp6) :=
  propLogic95 _ _ _ Shared03.fact162 fact224 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact281 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact282 : ¬(Finite (OnePoint ℕ)) :=
  propLogic31 _ _ Shared03.fact204 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact283 : ¬(Finite (sp6)) :=
  propLogic105 _ _ _ fact282 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact284 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h555 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h554 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact284 h555
    exact h554
private theorem fact286 : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
private theorem fact287 : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
private theorem fact288 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact289 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic70 _ _ _ fact287 fact288 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition290 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := by
  have h558 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
  exact h558
private theorem fact291 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  have _h559 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition290
  propLogic6 _ _ _ _ _ fact285 fact286 fact287 fact289 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact292 : ¬(TopologyByExample.RigidSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic102 _ _ _ fact292 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact294 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact295 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
private theorem fact296 : ¬(Countable TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact297 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic8 _ _ _ fact294 fact296 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact298 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact299 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ fact298 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact300 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ fact297 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact301 : TopologyByExample.OpenOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact302 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic19 _ _ _ fact286 fact301 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact303 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic14 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact304 : T0Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic14 _ _ fact303 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact305 : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic13 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact306 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic22 _ _ _ _ fact302 fact304 fact305 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact307 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ fact306 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact308 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact274 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact309 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic102 _ _ _ fact291 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact310 : TotallySeparatedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic19 _ _ _ fact286 fact304 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact311 : TotallyDisconnectedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic14 _ _ fact310 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h598 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h598
private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h599 : Nontrivial TopologyByExample.RealProjectivePlane := condition312
  have _h600 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition290
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact259 fact311 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact313 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition315 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h606 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h606
private theorem fact316 : ¬(PreconnectedSpace (sp1)) :=
  have _h607 : Nonempty TopologyByExample.RealProjectivePlane := condition315
  have _h608 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition290
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact317 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact276 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact318 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact316 fact317 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact319 : ¬(DiscreteTopology (sp1)) :=
  propLogic105 _ _ _ fact305 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact320 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact316 fact319 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact321 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact263 fact294 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact322 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic95 _ _ _ Shared00.fact269 fact301 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact323 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h622 : Nontrivial TopologyByExample.RealProjectivePlane := condition312
  have _h623 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition290
  propLogic100 _ _ _ _ Shared00.fact259 fact311 Shared00.fact266 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact324 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact268 fact302 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact325 : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
private theorem fact326 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact327 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic14 _ _ fact326 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact328 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic182 _ _ _ fact325 fact327 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact329 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic9 _ _ fact328 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h1 := h1))
private theorem fact330 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact260 fact329 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact332 : T1Space (sp1) :=
  propLogic95 _ _ _ Shared00.fact273 fact303 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact333 : T2Space (sp1) :=
  propLogic95 _ _ _ Shared00.fact272 fact285 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact334 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic13 _ _ fact288 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact335 : ¬(CompactSpace (sp1)) :=
  propLogic105 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact336 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
private theorem fact337 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic13 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact338 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic105 _ _ _ fact337 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact339 : ¬(Finite TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic7 _ _ fact334 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact340 : ¬(Finite (sp1)) :=
  propLogic105 _ _ _ fact339 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact341 : T0Space (sp1) :=
  propLogic95 _ _ _ Shared00.fact271 fact304 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared00.fact184, Shared00.fact203, Shared00.fact204, Shared00.fact185, Shared00.fact214, Shared00.fact189, fact0, fact1, fact2, fact3, Shared00.fact208, Shared00.fact212, Shared00.fact210, fact4, Shared00.fact202, fact5, Shared00.fact194, Shared00.fact193, Shared00.fact188, Shared00.fact192, Shared00.fact211, Shared00.fact207, Shared00.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared00.fact184) (dec_true Shared00.fact203) (dec_true Shared00.fact204) (dec_true Shared00.fact185) (dec_true Shared00.fact214) (dec_true Shared00.fact189) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false Shared00.fact208) (dec_false Shared00.fact212) (dec_true Shared00.fact210) (dec_false fact4) (dec_false Shared00.fact202) (dec_false fact5) (dec_true Shared00.fact194) (dec_true Shared00.fact193) (dec_false Shared00.fact188) (dec_true Shared00.fact192) (dec_true Shared00.fact211) (dec_false Shared00.fact207) (dec_false Shared00.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared00.fact213, realises51⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared00.fact157, Shared00.fact169, Shared00.fact166, Shared00.fact158, Shared00.fact182, Shared00.fact162, fact8, fact7, fact9, fact10, Shared00.fact170, Shared00.fact174, Shared00.fact171, Shared00.fact178, Shared00.fact165, fact6, Shared00.fact181, Shared00.fact180, Shared00.fact161, fact11, Shared00.fact173, Shared00.fact164, Shared00.fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared00.fact157) (dec_true Shared00.fact169) (dec_true Shared00.fact166) (dec_true Shared00.fact158) (dec_true Shared00.fact182) (dec_true Shared00.fact162) (dec_true fact8) (dec_true fact7) (dec_true fact9) (dec_true fact10) (dec_true Shared00.fact170) (dec_true Shared00.fact174) (dec_true Shared00.fact171) (dec_true Shared00.fact178) (dec_true Shared00.fact165) (dec_true fact6) (dec_true Shared00.fact181) (dec_true Shared00.fact180) (dec_true Shared00.fact161) (dec_true fact11) (dec_true Shared00.fact173) (dec_true Shared00.fact164) (dec_true Shared00.fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared00.fact179, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact13, fact14, fact15, fact16, fact17, fact12, fact22, fact23, fact24, fact27, fact28, fact29, fact30, fact31, fact33, fact35, fact36, fact37, fact38, fact25, fact39, fact26, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact12) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_true fact30) (dec_false fact31) (dec_false fact33) (dec_false fact35) (dec_true fact36) (dec_true fact37) (dec_false fact38) (dec_false fact25) (dec_true fact39) (dec_false fact26) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact41, realises59⟩
-- 00100110011100001011000: incidence-nonabelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨Shared01.fact202, Shared01.fact199, Shared01.fact195, Shared01.fact189, Shared01.fact198, Shared01.fact192, Shared01.fact200, fact42, fact43, Shared01.fact194, Shared01.fact201, fact44, fact46, fact47, fact48, fact49, Shared01.fact203, fact51, Shared01.fact191, fact54, fact55, Shared01.fact196, Shared01.fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false Shared01.fact202) (dec_false Shared01.fact199) (dec_true Shared01.fact195) (dec_false Shared01.fact189) (dec_false Shared01.fact198) (dec_true Shared01.fact192) (dec_true Shared01.fact200) (dec_false fact42) (dec_false fact43) (dec_true Shared01.fact194) (dec_true Shared01.fact201) (dec_true fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true Shared01.fact203) (dec_false fact51) (dec_true Shared01.fact191) (dec_true fact54) (dec_false fact55) (dec_false Shared01.fact196) (dec_false Shared01.fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, Shared01.fact204, realises82⟩
-- 00101110011100001011000: incidence-nonabelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) := ⟨fact57, fact61, fact63, fact56, fact64, fact65, fact59, fact66, fact67, fact58, fact68, fact69, fact71, fact75, fact76, fact77, fact72, fact80, fact81, fact84, fact85, fact74, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) = (fun i ↦ (855668 : Nat).testBit i.val) :=
  Core.mk_realises 855668 (dec_false fact57) (dec_false fact61) (dec_true fact63) (dec_false fact56) (dec_true fact64) (dec_true fact65) (dec_true fact59) (dec_false fact66) (dec_false fact67) (dec_true fact58) (dec_true fact68) (dec_true fact69) (dec_false fact71) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact72) (dec_false fact80) (dec_true fact81) (dec_true fact84) (dec_false fact85) (dec_false fact74) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855668 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic), inferInstance, fact73, realises83⟩
-- 00101100001010000011000: closed-extension(incidence-nonabelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact97, fact102, fact103, fact106, fact107, fact96, fact104, fact108, fact113, fact116, fact101, fact115, fact114, fact118, fact119, fact112, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) = (fun i ↦ (791604 : Nat).testBit i.val) :=
  Core.mk_realises 791604 (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_true fact90) (dec_true fact91) (dec_false fact97) (dec_false fact102) (dec_false fact103) (dec_false fact106) (dec_true fact107) (dec_false fact96) (dec_true fact104) (dec_false fact108) (dec_false fact113) (dec_false fact116) (dec_false fact101) (dec_false fact115) (dec_true fact114) (dec_true fact118) (dec_false fact119) (dec_false fact112) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)), inferInstance, fact98, realises96⟩
-- 00000011101101111100000: countable-power(naturals-supercontinuum-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T1Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T2Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(CompactSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(Finite (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) := ⟨fact121, fact123, fact122, fact124, fact125, fact128, fact132, fact133, fact139, fact140, fact141, fact142, fact147, fact149, fact153, fact154, fact155, fact156, fact159, fact164, fact166, fact167, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)) = (fun i ↦ (257472 : Nat).testBit i.val) :=
  Core.mk_realises 257472 (dec_false fact121) (dec_false fact123) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact128) (dec_true fact132) (dec_true fact133) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_false fact147) (dec_true fact149) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_false fact159) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257472 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.NaturalsSupercontinuumPower)), inferInstance, fact170, realises101⟩
-- 00000000001010001000000: sum(cofinite-naturals, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact171, fact172, fact173, fact174, fact175, fact184, fact190, fact191, fact195, fact197, fact199, fact201, fact203, fact204, fact208, fact210, fact211, fact212, fact214, fact193, fact215, fact196, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (70656 : Nat).testBit i.val) :=
  Core.mk_realises 70656 (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact184) (dec_false fact190) (dec_false fact191) (dec_false fact195) (dec_false fact197) (dec_true fact199) (dec_false fact201) (dec_true fact203) (dec_false fact204) (dec_false fact208) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact214) (dec_false fact193) (dec_false fact215) (dec_false fact196) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70656 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact218, realises143⟩
-- 00000100001010001010000: sum(cofinite-naturals, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) := ⟨fact219, fact220, fact221, fact222, fact223, fact226, fact227, fact228, fact231, fact233, fact235, fact237, fact240, fact241, fact242, fact244, fact245, fact246, fact247, fact229, fact248, fact232, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)) = (fun i ↦ (332832 : Nat).testBit i.val) :=
  Core.mk_realises 332832 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact231) (dec_false fact233) (dec_true fact235) (dec_false fact237) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_true fact247) (dec_false fact229) (dec_false fact248) (dec_false fact232) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (332832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)), inferInstance, fact250, realises145⟩
-- 00000100001010000010000: sum(four-point-crown, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) := ⟨fact251, fact253, fact255, fact257, fact259, fact261, fact262, fact265, fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact278, fact264, fact279, fact280, fact267, fact281, fact270, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)) = (fun i ↦ (267296 : Nat).testBit i.val) :=
  Core.mk_realises 267296 (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact259) (dec_true fact261) (dec_false fact262) (dec_false fact265) (dec_false fact269) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact264) (dec_false fact279) (dec_true fact280) (dec_false fact267) (dec_false fact281) (dec_false fact270) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)), inferInstance, fact263, realises168⟩
-- 00000000001111101100000: sum(real-projective-plane, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact293, fact299, fact300, fact307, fact308, fact309, fact313, fact314, fact318, fact320, fact321, fact322, fact323, fact324, fact330, fact331, fact332, fact333, fact335, fact316, fact338, fact319, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (228352 : Nat).testBit i.val) :=
  Core.mk_realises 228352 (dec_false fact293) (dec_false fact299) (dec_false fact300) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact313) (dec_false fact314) (dec_false fact318) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact330) (dec_false fact331) (dec_true fact332) (dec_true fact333) (dec_false fact335) (dec_false fact316) (dec_false fact338) (dec_false fact319) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (228352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, fact341, realises180⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
