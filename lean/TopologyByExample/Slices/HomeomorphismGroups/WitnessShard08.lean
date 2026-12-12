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
  propLogic25 _ _ _ Shared02.fact131 Shared02.fact123 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact1 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic146 _ _ _ _ Shared02.fact111 Shared03.fact278 Shared02.fact135 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ Shared02.fact140 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic41 _ _ _ Shared02.fact138 Shared02.fact129 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact7 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact8 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact9 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic1 _ _ Shared00.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact10 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic0 _ _ Shared00.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact11 : PreconnectedSpace Unit :=
  propLogic1 _ _ Shared00.fact193 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact12 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact13 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact14 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact15 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic173 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic173 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic173 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact18 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic37 _ _ _ Shared02.fact101 Shared02.fact107 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact19 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic21 _ _ _ fact18 Shared02.fact96 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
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
  propLogic93 _ _ _ fact19 Shared03.fact151 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact24 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h50 : Nonempty (OnePoint ℕ) := condition20
  have _h51 : Nonempty ℕ := condition21
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact26 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic71 _ _ _ Shared02.fact96 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact27 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic84 _ _ _ fact25 fact26 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact28 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact29 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact30 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact31 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact32 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ Shared02.fact98 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ _ _ _ _ fact32 Shared03.fact157 Shared02.fact101 Shared02.fact96 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact34 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic41 _ _ _ fact30 fact34 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact36 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic174 _ _ _ Shared02.fact107 Shared03.fact161 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact37 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic174 _ _ _ Shared02.fact109 Shared03.fact160 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact38 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic175 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact39 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic174 _ _ _ Shared02.fact99 Shared03.fact152 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact40 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact41 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic174 _ _ _ Shared02.fact103 Shared03.fact159 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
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
  have h76 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic12 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared00.fact180 Shared00.fact175 h77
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
  have h78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact42 h79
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
  have h80 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic0 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) Shared00.fact186 h81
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
  have h83 : ¬(Subsingleton (sp3)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Subsingleton (sp3)) Shared00.fact175 h84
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
  have h82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared00.fact180 fact45 h85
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
  have h86 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic176 (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared00.fact180 Shared00.fact190 Shared00.fact182 h87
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
  have h88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic75 (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) Shared00.fact179 Shared00.fact182 h89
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
  have h90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) fact42 h91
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
  have h93 : ¬(TopologyByExample.KCSpace (sp3)) := propLogic12 (Finite (sp3)) (TopologyByExample.KCSpace (sp3)) (TopologicalSpace.NoetherianSpace (sp3)) Shared00.fact176 Shared00.fact183 h94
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
  have h92 : ¬(T2Space (sp3)) := propLogic4 (TopologyByExample.KCSpace (sp3)) (T2Space (sp3)) fact50 h95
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
  have h97 : TopologyByExample.StronglyConnectedSpace (sp3) := propLogic0 (PreirreducibleSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact52 h99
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
  have h96 : PreconnectedSpace (sp3) := propLogic1 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact53 h100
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
  have h101 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic57 (CompactSpace (sp3)) (DiscreteTopology (sp3)) (TopologicalSpace.MetrizableSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared00.fact177 Shared00.fact180 Shared00.fact182 h102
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
  have h103 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.RigidSpace (sp2)) fact56 h106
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
  have h108 : TopologyByExample.HomogeneousSpace (sp2) := propLogic1 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 h110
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
  have h107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic12 (Finite (sp2)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact59 fact60 h112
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
  have h113 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic11 (Countable (sp2)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact62 fact58 h115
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
  have h119 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic12 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact56 h120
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
  have h121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact66 h122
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
  have h123 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact59 h124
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
  have h125 : TopologyByExample.OpenOrbitsSpace (sp2) := propLogic0 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact59 h126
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
  have h128 : ¬(Subsingleton (sp2)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Subsingleton (sp2)) fact56 h129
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
  have h127 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact70 h130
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
  have h132 : T0Space (sp2) := propLogic1 (T0Space (sp2)) (T1Space (sp2)) fact72 h134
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
  have h135 : ¬(DiscreteTopology (sp2)) := propLogic3 (DiscreteTopology (sp2)) (Finite (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact64 fact60 h136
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
  have h131 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic176 (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact58 fact73 fact74 h137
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
  have h138 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic75 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact62 fact74 h139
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
  have h140 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) fact66 h141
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
  have h143 : ¬(TopologyByExample.KCSpace (sp2)) := propLogic12 (Finite (sp2)) (TopologyByExample.KCSpace (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 fact60 h145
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
  have h142 : ¬(T2Space (sp2)) := propLogic4 (TopologyByExample.KCSpace (sp2)) (T2Space (sp2)) fact79 h146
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
  have h147 : CompactSpace (sp2) := propLogic1 (CompactSpace (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 h148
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
  have h150 : TopologyByExample.StronglyConnectedSpace (sp2) := propLogic0 (PreirreducibleSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact82 h152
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
  have h149 : PreconnectedSpace (sp2) := propLogic1 (PreconnectedSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact83 h153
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
  have h154 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic57 (CompactSpace (sp2)) (DiscreteTopology (sp2)) (TopologicalSpace.MetrizableSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact81 fact58 fact74 h155
  exact h154
private theorem fact86 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact87 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact88 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact91 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem fact92 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem fact93 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem fact94 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem fact95 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact96 : FrechetUrysohnSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MetricFan)))
private theorem fact97 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem fact98 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan) :=
  propLogic35 _ _ _ _ _ fact92 fact94 fact96 fact97 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact99 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic78 _ _ _ fact98 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact100 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact101 : T1Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact102 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic37 _ _ _ fact92 fact101 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nontrivial (CofiniteTopology ℕ) := by
  have h186 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h186
  have h185 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h186
    exact (inferInstance))
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty TopologyByExample.MetricFan := by
  have h188 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h188
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h187 : Nontrivial (CofiniteTopology ℕ) := condition103
  have _h189 : Nonempty TopologyByExample.MetricFan := condition104
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact102 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty (CofiniteTopology ℕ) := by
  have h196 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h196
  have h195 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h196
    exact (inferInstance))
  exact h195
private theorem fact108 : ¬(PreconnectedSpace (sp4)) :=
  have _h197 : Nonempty (CofiniteTopology ℕ) := condition107
  have _h198 : Nonempty TopologyByExample.MetricFan := condition104
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact110 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact108 fact109 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact111 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact112 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact108 fact111 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact113 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact114 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact55 fact113 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact115 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact116 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ fact115 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact117 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.MetricFan :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.MetricFan)))
private theorem fact118 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h218 : Nontrivial (CofiniteTopology ℕ) := condition103
  have _h219 : Nonempty TopologyByExample.MetricFan := condition104
  propLogic86 _ _ _ _ Shared02.fact50 fact102 fact117 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact120 : Countable TopologyByExample.MetricFan := inferInstance
private theorem fact121 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic37 _ _ _ fact120 fact95 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact122 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic177 _ _ _ _ _ _ _ Shared02.fact45 fact121 fact92 fact122 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact124 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact126 : T1Space (sp4) :=
  propLogic87 _ _ _ Shared02.fact37 fact101 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact127 : ¬(T2Space (sp4)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact128 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact129 : ¬(CompactSpace (sp4)) :=
  propLogic83 _ _ _ fact128 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact130 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact131 : ¬(Finite (sp4)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact132 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact133 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared02.fact38 fact132 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact134 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h253 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h252 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact134 h253
    exact h252
private theorem fact136 : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
private theorem fact137 : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
private theorem fact138 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact139 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic121 _ _ _ fact137 fact138 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := by
  have h256 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
  exact h256
private theorem fact141 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  have _h257 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition140
  propLogic20 _ _ _ _ _ fact135 fact136 fact137 fact139 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact142 : ¬(TopologyByExample.RigidSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact143 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic100 _ _ _ fact142 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact144 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact145 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
private theorem fact146 : ¬(Countable TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact147 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic21 _ _ _ fact144 fact146 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact148 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact149 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic100 _ _ _ fact148 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact150 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic100 _ _ _ fact147 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact151 : TopologyByExample.OpenOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact152 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ _ fact136 fact151 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact153 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact154 : T0Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact155 : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact156 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic43 _ _ _ _ fact152 fact154 fact155 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact157 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic100 _ _ _ fact156 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact158 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic94 _ _ _ Shared02.fact187 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact159 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic100 _ _ _ fact141 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact160 : TotallySeparatedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ _ fact136 fact154 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact161 : TotallyDisconnectedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h296 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h296
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h297 : Nontrivial TopologyByExample.RealProjectivePlane := condition162
  have _h298 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition140
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact172 fact161 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h304 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h304
private theorem fact166 : ¬(PreconnectedSpace (sp1)) :=
  have _h305 : Nonempty TopologyByExample.RealProjectivePlane := condition165
  have _h306 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition140
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact167 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic96 _ _ _ Shared02.fact189 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact168 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact166 fact167 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact169 : ¬(DiscreteTopology (sp1)) :=
  propLogic103 _ _ _ fact155 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact170 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact166 fact169 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact171 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic39 _ _ _ Shared02.fact176 fact144 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact172 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic97 _ _ _ Shared02.fact182 fact151 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact173 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h320 : Nontrivial TopologyByExample.RealProjectivePlane := condition162
  have _h321 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition140
  propLogic86 _ _ _ _ Shared02.fact172 fact161 Shared02.fact179 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact174 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic39 _ _ _ Shared02.fact181 fact152 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact175 : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
private theorem fact176 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact177 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact178 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic178 _ _ _ fact175 fact177 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact179 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic22 _ _ fact178 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h1 := h1))
private theorem fact180 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic39 _ _ _ Shared02.fact173 fact179 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact181 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact182 : T1Space (sp1) :=
  propLogic97 _ _ _ Shared02.fact186 fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact183 : T2Space (sp1) :=
  propLogic97 _ _ _ Shared02.fact185 fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact184 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact185 : ¬(CompactSpace (sp1)) :=
  propLogic103 _ _ _ fact184 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact186 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
private theorem fact187 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic103 _ _ _ fact187 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact189 : ¬(Finite TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact190 : ¬(Finite (sp1)) :=
  propLogic103 _ _ _ fact189 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact191 : T0Space (sp1) :=
  propLogic97 _ _ _ Shared02.fact184 fact154 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := by
  have h354 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h354
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h355 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition192
  propLogic29 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact194 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h359 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition192
  propLogic23 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact195 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp5)))
private theorem fact196 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h363 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition192
  propLogic15 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact197 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h366 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition192
  propLogic30 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact198 : T2Space TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.t2Space
private theorem fact199 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
private theorem fact200 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic91 _ _ _ fact198 fact199 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact201 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
private theorem fact202 : TopologyByExample.BihomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact203 : TopologyByExample.HomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact204 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact205 : TopologyByExample.BihomogeneousSpace (sp5) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact206 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
private theorem fact207 : T1Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact208 : T0Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact209 : TotallySeparatedSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic7 _ _ _ fact206 fact208 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact210 : TotallySeparatedSpace (sp5) :=
  propLogic18 _ _ fact209 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact211 : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) :=
  propLogic7 _ _ _ fact210 fact204 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp5)))
private theorem fact212 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  have _h389 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition192
  propLogic31 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact213 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp5)))
private theorem fact214 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp5)))
private theorem fact215 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := by
  have h398 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h398
private theorem fact217 : ¬(Subsingleton TopologyByExample.NaturalsSupercontinuumPower) :=
  have _h399 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := condition216
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact218 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic26 _ _ _ fact201 fact217 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact219 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic27 _ _ fact218 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact220 : ZeroDimensionalSpace (sp5) :=
  propLogic18 _ _ fact206 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact221 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic7 _ _ _ fact220 fact214 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp5)))
private theorem fact222 : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) := TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
private theorem fact223 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic21 _ _ _ fact198 fact222 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact224 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic17 _ _ fact223 («conditional_rule.countable-power-separable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact225 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic22 _ _ fact224 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact226 : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) :=
  propLogic125 _ _ fact201 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact227 : T1Space (sp5) :=
  propLogic18 _ _ fact207 («conditional_rule.countable-power-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact228 : T2Space (sp5) :=
  propLogic18 _ _ fact198 («conditional_rule.countable-power-t2» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact229 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
private theorem fact230 : ¬(CompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact231 : ¬(CompactSpace (sp5)) :=
  propLogic17 _ _ fact230 («conditional_rule.countable-power-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact232 : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
private theorem fact233 : ¬(SecondCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact234 : ¬(IndiscreteTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact235 : ¬(PreconnectedSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic3 _ _ _ fact206 fact234 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact236 : ¬(PreconnectedSpace (sp5)) :=
  propLogic17 _ _ fact235 («conditional_rule.countable-power-connected» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact237 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact238 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic17 _ _ fact237 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact239 : ¬(DiscreteTopology (sp5)) :=
  propLogic24 _ _ fact217 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact240 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ fact233 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact241 : ¬(Finite (sp5)) :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact242 : T0Space (sp5) :=
  propLogic18 _ _ fact208 («conditional_rule.countable-power-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact243 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact166 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact244 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic72 _ _ Shared03.fact147 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (ℕ)))
private theorem fact245 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact244 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact246 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic72 _ _ Shared03.fact145 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (ℕ)))
private theorem fact247 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact246 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact248 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic72 _ _ Shared03.fact135 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem fact249 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact248 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact250 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic72 _ _ Shared03.fact162 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (ℕ)))
private theorem fact251 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact250 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact252 : CompactSpace (OnePoint ℕ) :=
  propLogic73 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact253 : TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ) :=
  propLogic11 _ _ _ fact252 Shared02.fact109 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition254 : Nontrivial TopologyByExample.FourPointCrown := by
  have h466 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h466
private theorem fact255 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h467 : Nontrivial TopologyByExample.FourPointCrown := condition254
  have _h468 : Nonempty (OnePoint ℕ) := condition20
  propLogic101 _ _ _ _ _ Shared01.fact157 fact18 Shared01.fact151 fact253 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h471 : Nontrivial TopologyByExample.FourPointCrown := condition254
  have _h472 : Nonempty (OnePoint ℕ) := condition20
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact257 : T0Space (sp6) :=
  propLogic97 _ _ _ Shared01.fact152 Shared02.fact103 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact258 : ¬(T1Space (sp6)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact259 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition260 : Nonempty TopologyByExample.FourPointCrown := by
  have h482 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h482
private theorem fact261 : ¬(PreconnectedSpace (sp6)) :=
  have _h483 : Nonempty TopologyByExample.FourPointCrown := condition260
  have _h484 : Nonempty (OnePoint ℕ) := condition20
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact262 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact263 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact261 fact262 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact264 : ¬(DiscreteTopology (sp6)) :=
  propLogic96 _ _ _ Shared01.fact162 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact265 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact261 fact264 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact266 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ) :=
  propLogic1 _ _ Shared03.fact149 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (ℕ)))
private theorem fact267 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic39 _ _ _ Shared01.fact163 fact266 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact268 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact165 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact269 : TopologyByExample.AlmostDiscreteSpace (OnePoint ℕ) :=
  propLogic179 _ _ _ Shared03.fact133 Shared03.fact134 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact270 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint ℕ)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h504 : Nontrivial TopologyByExample.FourPointCrown := condition254
  have _h505 : Nonempty (OnePoint ℕ) := condition20
  propLogic86 _ _ _ _ Shared01.fact157 fact18 fact270 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic164 _ _ _ _ _ _ _ Shared01.fact168 fact32 Shared01.fact167 Shared01.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact274 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact275 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact276 : ¬(T2Space (sp6)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact277 : CompactSpace (sp6) :=
  propLogic97 _ _ _ Shared01.fact150 fact252 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact161 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact279 : ¬(Finite (OnePoint ℕ)) :=
  propLogic74 _ _ Shared03.fact134 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact280 : ¬(Finite (sp6)) :=
  propLogic103 _ _ _ fact279 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact282 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact283 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact284 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact285 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact286 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h536 : Nontrivial (CofiniteTopology ℕ) := condition103
  have _h537 : Nonempty (OnePoint ℕ) := condition20
  propLogic106 _ _ _ _ _ Shared02.fact50 fact18 Shared02.fact43 fact253 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact287 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h540 : Nontrivial (CofiniteTopology ℕ) := condition103
  have _h541 : Nonempty (OnePoint ℕ) := condition20
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact18 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact289 : ¬(PreconnectedSpace (sp7)) :=
  have _h547 : Nonempty (CofiniteTopology ℕ) := condition107
  have _h548 : Nonempty (OnePoint ℕ) := condition20
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact290 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact291 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic82 _ _ _ fact289 fact290 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact292 : ¬(DiscreteTopology (sp7)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact293 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact289 fact292 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact294 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic38 _ _ _ Shared02.fact55 fact266 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact295 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ)) :=
  propLogic12 _ _ _ Shared02.fact101 Shared02.fact96 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact296 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic83 _ _ _ fact295 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact297 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h564 : Nontrivial (CofiniteTopology ℕ) := condition103
  have _h565 : Nonempty (OnePoint ℕ) := condition20
  propLogic86 _ _ _ _ Shared02.fact50 fact18 fact270 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact298 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic177 _ _ _ _ _ _ _ Shared02.fact45 fact32 Shared02.fact101 Shared02.fact96 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact300 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact302 : T1Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact37 Shared02.fact107 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact303 : ¬(T2Space (sp7)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact304 : CompactSpace (sp7) :=
  propLogic87 _ _ _ Shared02.fact42 fact252 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact305 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact306 : ¬(Finite (sp7)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact307 : T0Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact38 Shared02.fact103 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h588 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp2)))
  have h587 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic74 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp2)) fact57 h588
  exact h587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h590 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp2)))
  have h589 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) fact61 h590
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h592 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp2)))
  have h591 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) fact63 h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h594 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp2)))
  have h593 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp2)) fact56 h594
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h596 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp2)))
  have h595 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact64 h596
  exact h595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h598 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp2)))
  have h597 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic60 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp2)) fact65 h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : Countable (sp0) := by
  have h602 : ((Countable (sp0)) ↔ (Countable (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp2)))
  have h601 : Countable (sp0) := propLogic60 (Countable (sp0)) (Countable (sp2)) fact62 h602
  exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : BaireSpace (sp0) := by
  have h604 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h603 : BaireSpace (sp0) := propLogic73 (BaireSpace (sp0)) h604
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(AlexandrovDiscrete (sp2)) := by
  have h607 : (AlexandrovDiscrete (sp2)) → (T1Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : AlexandrovDiscrete (sp2) := h1
    let : T1Space (sp2) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h606 : ¬(AlexandrovDiscrete (sp2)) := propLogic3 (AlexandrovDiscrete (sp2)) (DiscreteTopology (sp2)) (T1Space (sp2)) fact72 fact74 h607
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(AlexandrovDiscrete (sp0)) := by
  have h608 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp2)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp2))))
  have h605 : ¬(AlexandrovDiscrete (sp0)) := propLogic72 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp2)) fact316 h608
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h609 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h600 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic168 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact314 fact315 fact317 h609
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h610 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h599 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact318 h610
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : T0Space (sp0) := by
  have h613 : ((T0Space (sp0)) ↔ (T0Space (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp2)))
  have h612 : T0Space (sp0) := propLogic60 (T0Space (sp0)) (T0Space (sp2)) fact73 h613
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : TopologicalSpace.NoetherianSpace (sp0) := by
  have h616 : ((TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp2)))
  have h615 : TopologicalSpace.NoetherianSpace (sp0) := propLogic60 (TopologicalSpace.NoetherianSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp2)) fact78 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(Finite (sp0)) := by
  have h618 : ((Finite (sp0)) ↔ (Finite (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp2)))
  have h617 : ¬(Finite (sp0)) := propLogic74 (Finite (sp0)) (Finite (sp2)) fact60 h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(T1Space (sp0)) := by
  have h619 : (Countable (sp0)) → (T1Space (sp0)) → (TopologicalSpace.NoetherianSpace (sp0)) → (BaireSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : T1Space (sp0) := h2
    let : TopologicalSpace.NoetherianSpace (sp0) := h3
    let : BaireSpace (sp0) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp0))
  have h614 : ¬(T1Space (sp0)) := propLogic169 (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) (T1Space (sp0)) fact314 fact321 fact315 fact322 h619
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h620 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h611 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic16 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact320 fact323 h620
  exact h611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h622 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h621 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact324 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h625 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h624 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h625
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(Subsingleton (sp0)) := by
  have h627 : (Subsingleton (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h626 : ¬(Subsingleton (sp0)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (Subsingleton (sp0)) fact311 h627
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h628 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h623 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact326 fact327 h628
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h630 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp2)))
  have h629 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) fact68 h630
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h632 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h631 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact318 h632
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(BaireSpace (sp2)) := by
  have h638 : (Countable (sp2)) → (T1Space (sp2)) → (TopologicalSpace.NoetherianSpace (sp2)) → (BaireSpace (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3 h4
    let : Countable (sp2) := h1
    let : T1Space (sp2) := h2
    let : TopologicalSpace.NoetherianSpace (sp2) := h3
    let : BaireSpace (sp2) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp2))
  have h637 : ¬(BaireSpace (sp2)) := propLogic55 (BaireSpace (sp2)) (Countable (sp2)) (Finite (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) (T1Space (sp2)) fact62 fact72 fact78 fact60 h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h639 : (TopologyByExample.ScatteredSpace (sp2)) → (BaireSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.ScatteredSpace (sp2) := h1
    exact («conditional_rule.scattered-implies-baire» (X := X) : BaireSpace (sp2))
  have h636 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic4 (BaireSpace (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact331 h639
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h640 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp2)))
  have h635 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic74 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp2)) fact332 h640
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(DiscreteTopology (sp0)) := by
  have h641 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h634 : ¬(DiscreteTopology (sp0)) := propLogic2 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact333 h641
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h642 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h633 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic75 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact314 fact334 h642
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : CompactSpace (sp0) := by
  have h646 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp2)))
  have h645 : CompactSpace (sp0) := propLogic60 (CompactSpace (sp0)) (CompactSpace (sp2)) fact81 h646
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(T2Space (sp0)) := by
  have h647 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h644 : ¬(T2Space (sp0)) := propLogic143 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact336 fact314 fact333 h647
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h648 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h643 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact320 fact337 h648
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h651 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp2
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h650 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp0)) h651
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : PreconnectedSpace (sp0) := by
  have h652 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h649 : PreconnectedSpace (sp0) := propLogic1 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact339 h652
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h654 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h653 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact337 h654
  exact h653
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared03.fact277, Shared02.fact131, Shared02.fact132, Shared02.fact111, Shared02.fact142, Shared02.fact118, fact0, fact1, fact2, fact3, Shared02.fact136, Shared02.fact140, Shared02.fact138, fact4, Shared02.fact130, fact5, Shared03.fact281, Shared03.fact280, Shared02.fact114, Shared02.fact121, Shared03.fact273, Shared02.fact135, Shared02.fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared03.fact277) (dec_true Shared02.fact131) (dec_true Shared02.fact132) (dec_true Shared02.fact111) (dec_true Shared02.fact142) (dec_true Shared02.fact118) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false Shared02.fact136) (dec_false Shared02.fact140) (dec_true Shared02.fact138) (dec_false fact4) (dec_false Shared02.fact130) (dec_false fact5) (dec_true Shared03.fact281) (dec_true Shared03.fact280) (dec_false Shared02.fact114) (dec_true Shared02.fact121) (dec_true Shared03.fact273) (dec_false Shared02.fact135) (dec_false Shared02.fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared03.fact278, realises51⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared00.fact191, Shared00.fact203, Shared00.fact200, Shared00.fact192, Shared00.fact216, Shared00.fact196, fact8, fact7, fact9, fact10, Shared00.fact204, Shared00.fact208, Shared00.fact205, Shared00.fact212, Shared00.fact199, fact6, Shared00.fact215, Shared00.fact214, Shared00.fact195, fact11, Shared00.fact207, Shared00.fact198, Shared00.fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared00.fact191) (dec_true Shared00.fact203) (dec_true Shared00.fact200) (dec_true Shared00.fact192) (dec_true Shared00.fact216) (dec_true Shared00.fact196) (dec_true fact8) (dec_true fact7) (dec_true fact9) (dec_true fact10) (dec_true Shared00.fact204) (dec_true Shared00.fact208) (dec_true Shared00.fact205) (dec_true Shared00.fact212) (dec_true Shared00.fact199) (dec_true fact6) (dec_true Shared00.fact215) (dec_true Shared00.fact214) (dec_true Shared00.fact195) (dec_true fact11) (dec_true Shared00.fact207) (dec_true Shared00.fact198) (dec_true Shared00.fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared00.fact213, realises56⟩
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
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨Shared00.fact188, Shared00.fact185, Shared00.fact181, Shared00.fact175, Shared00.fact184, Shared00.fact178, Shared00.fact186, fact42, fact43, Shared00.fact180, Shared00.fact187, fact44, fact46, fact47, fact48, fact49, Shared00.fact189, fact51, Shared00.fact177, fact54, fact55, Shared00.fact182, Shared00.fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false Shared00.fact188) (dec_false Shared00.fact185) (dec_true Shared00.fact181) (dec_false Shared00.fact175) (dec_false Shared00.fact184) (dec_true Shared00.fact178) (dec_true Shared00.fact186) (dec_false fact42) (dec_false fact43) (dec_true Shared00.fact180) (dec_true Shared00.fact187) (dec_true fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true Shared00.fact189) (dec_false fact51) (dec_true Shared00.fact177) (dec_true fact54) (dec_false fact55) (dec_false Shared00.fact182) (dec_false Shared00.fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, Shared00.fact190, realises82⟩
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
-- 00000000001010001000000: sum(cofinite-naturals, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact86, fact87, fact88, fact89, fact90, fact99, fact105, fact106, fact110, fact112, fact114, fact116, fact118, fact119, fact123, fact125, fact126, fact127, fact129, fact108, fact130, fact111, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (70656 : Nat).testBit i.val) :=
  Core.mk_realises 70656 (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact99) (dec_false fact105) (dec_false fact106) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_true fact118) (dec_false fact119) (dec_false fact123) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact129) (dec_false fact108) (dec_false fact130) (dec_false fact111) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70656 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact133, realises101⟩
-- 00000000001111101100000: sum(real-projective-plane, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact143, fact149, fact150, fact157, fact158, fact159, fact163, fact164, fact168, fact170, fact171, fact172, fact173, fact174, fact180, fact181, fact182, fact183, fact185, fact166, fact188, fact169, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (228352 : Nat).testBit i.val) :=
  Core.mk_realises 228352 (dec_false fact143) (dec_false fact149) (dec_false fact150) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact163) (dec_false fact164) (dec_false fact168) (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact180) (dec_false fact181) (dec_true fact182) (dec_true fact183) (dec_false fact185) (dec_false fact166) (dec_false fact188) (dec_false fact169) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (228352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, fact191, realises118⟩
-- 00000011101101111100000: countable-power(naturals-supercontinuum-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T1Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T2Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(CompactSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(Finite (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) := ⟨fact193, fact195, fact194, fact196, fact197, fact200, fact204, fact205, fact211, fact212, fact213, fact214, fact219, fact221, fact225, fact226, fact227, fact228, fact231, fact236, fact238, fact239, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)) = (fun i ↦ (257472 : Nat).testBit i.val) :=
  Core.mk_realises 257472 (dec_false fact193) (dec_false fact195) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact200) (dec_true fact204) (dec_true fact205) (dec_true fact211) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_false fact219) (dec_true fact221) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_false fact231) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257472 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.NaturalsSupercontinuumPower)), inferInstance, fact242, realises123⟩
-- 00000100001010000010000: sum(four-point-crown, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) := ⟨fact243, fact245, fact247, fact249, fact251, fact255, fact256, fact259, fact263, fact265, fact267, fact268, fact271, fact272, fact273, fact275, fact258, fact276, fact277, fact261, fact278, fact264, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)) = (fun i ↦ (267296 : Nat).testBit i.val) :=
  Core.mk_realises 267296 (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_true fact255) (dec_false fact256) (dec_false fact259) (dec_false fact263) (dec_false fact265) (dec_true fact267) (dec_false fact268) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_false fact258) (dec_false fact276) (dec_true fact277) (dec_false fact261) (dec_false fact278) (dec_false fact264) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)), inferInstance, fact257, realises144⟩
-- 00000100001010001010000: sum(cofinite-naturals, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) := ⟨fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact291, fact293, fact294, fact296, fact297, fact298, fact299, fact301, fact302, fact303, fact304, fact289, fact305, fact292, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)) = (fun i ↦ (332832 : Nat).testBit i.val) :=
  Core.mk_realises 332832 (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_true fact304) (dec_false fact289) (dec_false fact305) (dec_false fact292) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (332832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)), inferInstance, fact307, realises146⟩
-- 00101100001010000011000: closed-extension(incidence-nonabelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact319, fact324, fact325, fact328, fact329, fact318, fact326, fact330, fact335, fact338, fact323, fact337, fact336, fact340, fact341, fact334, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) = (fun i ↦ (791604 : Nat).testBit i.val) :=
  Core.mk_realises 791604 (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_false fact319) (dec_false fact324) (dec_false fact325) (dec_false fact328) (dec_true fact329) (dec_false fact318) (dec_true fact326) (dec_false fact330) (dec_false fact335) (dec_false fact338) (dec_false fact323) (dec_false fact337) (dec_true fact336) (dec_true fact340) (dec_false fact341) (dec_false fact334) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)), inferInstance, fact320, realises169⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
