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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)
private noncomputable abbrev sp2 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp3 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
private noncomputable abbrev sp4 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp6 := ℕ → (TopologyByExample.NaturalsSupercontinuumPower)
private noncomputable abbrev sp7 := (TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp8 := (CofiniteTopology ℕ) ⊕ (OnePoint ℕ)
private theorem fact0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ _ Shared03.fact240 Shared03.fact232 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact1 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ _ _ Shared03.fact220 Shared03.fact251 Shared03.fact244 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ _ Shared03.fact247 Shared03.fact238 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact6 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact7 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact8 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic7 _ _ Shared03.fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact9 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic0 _ _ Shared03.fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact10 : PreconnectedSpace Unit :=
  propLogic7 _ _ Shared03.fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact11 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact12 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact13 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact14 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic186 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic186 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic186 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact17 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic39 _ _ _ Shared00.fact165 Shared00.fact167 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact18 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic22 _ _ _ fact17 Shared00.fact162 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nonempty (OnePoint ℕ) := by
  have h36 : Nonempty (OnePoint ℕ) := inferInstance
  exact h36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty ℕ := by
  have h39 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h39
  have h38 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h39
    exact (inferInstance))
  exact h38
private theorem fact21 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h37 : Nonempty (OnePoint ℕ) := condition19
  have _h40 : Nonempty ℕ := condition20
  propLogic101 _ _ _ fact18 Shared03.fact40 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic9 _ _ fact21 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact24 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h48 : Nonempty (OnePoint ℕ) := condition19
  have _h49 : Nonempty ℕ := condition20
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact25 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic75 _ _ _ Shared00.fact162 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic92 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact31 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ Shared00.fact163 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic146 _ _ _ _ _ _ _ fact31 Shared03.fact46 Shared00.fact165 Shared00.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact33 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact34 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic24 _ _ _ fact29 fact33 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact35 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic187 _ _ _ Shared00.fact167 Shared03.fact50 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact36 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic187 _ _ _ Shared00.fact169 Shared03.fact49 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact37 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic188 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact38 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic187 _ _ _ Shared00.fact164 Shared03.fact41 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact39 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact40 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic187 _ _ _ Shared00.fact166 Shared03.fact48 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have h76 : ∃ a b : TopologyByExample.Spaces.Incidence.mixed.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.mixed_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nonabelian := h76
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h77 : (TopologyByExample.RigidSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.RigidSpace (sp4) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h74 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.RigidSpace (sp4)) fact41 h77
  exact h74
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have h80 : ∃ g : TopologyByExample.Spaces.Incidence.mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.mixed_order
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nontorsion := h80
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h81 : (TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp4) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h78 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic9 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact43 h81
  exact h78
private theorem fact45 : Countable (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
private theorem fact46 : TopologyByExample.UniquelyHomogeneousSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h85 : (Countable (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.CountableHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp4))
  have h82 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic14 (Countable (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact45 fact46 h85
  exact h82
private theorem fact48 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.HomogeneousSpace (sp4) := by
  have h88 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h87 : TopologyByExample.HomogeneousSpace (sp4) := propLogic7 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact46 h88
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h90 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h89 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic15 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact46 fact41 h90
  exact h89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h92 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h91 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) fact50 h92
  exact h91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h94 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h93 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic7 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact49 h94
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h96 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h95 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic0 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact49 h96
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(Subsingleton (sp4)) := by
  have h99 : (Subsingleton (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : Subsingleton (sp4) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h98 : ¬(Subsingleton (sp4)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (Subsingleton (sp4)) fact41 h99
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := by
  have h100 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h97 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := propLogic47 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact46 fact54 h100
  exact h97
private theorem fact56 : T1Space (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : T0Space (sp4) := by
  have h104 : (T1Space (sp4)) → (T0Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T1Space (sp4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp4))
  have h102 : T0Space (sp4) := propLogic7 (T0Space (sp4)) (T1Space (sp4)) fact56 h104
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(DiscreteTopology (sp4)) := by
  have h106 : (DiscreteTopology (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : DiscreteTopology (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h105 : ¬(DiscreteTopology (sp4)) := propLogic22 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact46 fact41 h106
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h107 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h101 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic49 (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact46 fact57 fact58 h107
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h109 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic29 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact45 fact58 h109
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h111 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) fact50 h111
  exact h110
private theorem fact62 : TopologicalSpace.NoetherianSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.noetherian))
private theorem fact63 : ¬(Finite (sp4)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp4)) := by
  have h116 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.KCSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.KCSpace (sp4) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp4))
  have h113 : ¬(TopologyByExample.KCSpace (sp4)) := propLogic15 (Finite (sp4)) (TopologyByExample.KCSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact62 fact63 h116
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(T2Space (sp4)) := by
  have h117 : (T2Space (sp4)) → (TopologyByExample.KCSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp4))
  have h112 : ¬(T2Space (sp4)) := propLogic2 (TopologyByExample.KCSpace (sp4)) (T2Space (sp4)) fact64 h117
  exact h112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : CompactSpace (sp4) := by
  have h119 : (TopologicalSpace.NoetherianSpace (sp4)) → (CompactSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp4))
  have h118 : CompactSpace (sp4) := propLogic7 (CompactSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact62 h119
  exact h118
private theorem fact67 : PreirreducibleSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : TopologyByExample.StronglyConnectedSpace (sp4) := by
  have h123 : (PreirreducibleSpace (sp4)) → (TopologyByExample.StronglyConnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : PreirreducibleSpace (sp4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp4))
  have h121 : TopologyByExample.StronglyConnectedSpace (sp4) := propLogic0 (PreirreducibleSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact67 h123
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : PreconnectedSpace (sp4) := by
  have h124 : (TopologyByExample.StronglyConnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h120 : PreconnectedSpace (sp4) := propLogic7 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact68 h124
  exact h120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h126 : (CompactSpace (sp4)) → (TopologicalSpace.MetrizableSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : CompactSpace (sp4) := h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h125 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic48 (CompactSpace (sp4)) (DiscreteTopology (sp4)) (TopologicalSpace.MetrizableSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact66 fact46 fact58 h126
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h128 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.BihomogeneousSpace (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp3))
  have h127 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic15 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) Shared01.fact90 Shared01.fact79 h128
  exact h127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h130 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact71 h130
  exact h129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h132 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h131 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic7 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) Shared01.fact95 h132
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h134 : (Countable (sp3)) → (¬(DiscreteTopology (sp3))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : Countable (sp3) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)))
  have h133 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic29 (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) Shared01.fact80 Shared01.fact93 h134
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h136 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h135 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) fact71 h136
  exact h135
private theorem fact76 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact77 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact78 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact79 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact80 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact81 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem fact82 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem fact83 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem fact84 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem fact85 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact86 : FrechetUrysohnSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MetricFan)))
private theorem fact87 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem fact88 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan) :=
  propLogic77 _ _ _ _ _ fact82 fact84 fact86 fact87 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic86 _ _ _ fact88 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact91 : T1Space TopologyByExample.MetricFan :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact92 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic39 _ _ _ fact82 fact91 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nontrivial (CofiniteTopology ℕ) := by
  have h167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h167
  have h166 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h167
    exact (inferInstance))
  exact h166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.MetricFan := by
  have h169 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h169
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h168 : Nontrivial (CofiniteTopology ℕ) := condition93
  have _h170 : Nonempty TopologyByExample.MetricFan := condition94
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact92 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty (CofiniteTopology ℕ) := by
  have h177 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h177
  have h176 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h177
    exact (inferInstance))
  exact h176
private theorem fact98 : ¬(PreconnectedSpace (sp5)) :=
  have _h178 : Nonempty (CofiniteTopology ℕ) := condition97
  have _h179 : Nonempty TopologyByExample.MetricFan := condition94
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact99 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact98 fact99 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact101 : ¬(DiscreteTopology (sp5)) :=
  propLogic89 _ _ _ Shared01.fact4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact98 fact101 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact103 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact104 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic19 _ _ _ Shared01.fact19 fact103 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact105 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic61 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic91 _ _ _ fact105 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact107 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.MetricFan :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.MetricFan)))
private theorem fact108 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h199 : Nontrivial (CofiniteTopology ℕ) := condition93
  have _h200 : Nonempty TopologyByExample.MetricFan := condition94
  propLogic94 _ _ _ _ Shared01.fact14 fact92 fact107 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact110 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact109 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact111 : Countable TopologyByExample.MetricFan := inferInstance
private theorem fact112 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic39 _ _ _ fact111 fact85 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact113 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic9 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact114 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic189 _ _ _ _ _ _ _ Shared01.fact9 fact112 fact82 fact113 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact115 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact116 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact115 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact117 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared01.fact1 fact91 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact118 : ¬(T2Space (sp5)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic9 _ _ fact87 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact120 : ¬(CompactSpace (sp5)) :=
  propLogic91 _ _ _ fact119 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact122 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared01.fact17 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact123 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact124 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared01.fact2 fact123 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact125 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h236 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h235 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact125 h236
    exact h235
private theorem fact127 : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
private theorem fact128 : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
private theorem fact129 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
private theorem fact130 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic144 _ _ _ fact128 fact129 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := by
  have h239 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
  exact h239
private theorem fact132 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  have _h240 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition131
  propLogic65 _ _ _ _ _ fact126 fact127 fact128 fact130 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact133 : ¬(TopologyByExample.RigidSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic110 _ _ _ fact133 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact135 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact136 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
private theorem fact137 : ¬(Countable TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact138 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic22 _ _ _ fact135 fact137 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact139 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact140 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ fact139 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact141 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ fact138 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact142 : TopologyByExample.OpenOrbitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact143 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic13 _ _ _ fact127 fact142 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact144 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact145 : T0Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact146 : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic9 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact147 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic4 _ _ _ _ fact143 fact145 fact146 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact148 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ fact147 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact149 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared02.fact325 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact150 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic110 _ _ _ fact132 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact151 : TotallySeparatedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic13 _ _ _ fact127 fact145 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact152 : TotallyDisconnectedSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h279 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h279
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h280 : Nontrivial TopologyByExample.RealProjectivePlane := condition153
  have _h281 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition131
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact310 fact152 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h287 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h287
private theorem fact157 : ¬(PreconnectedSpace (sp2)) :=
  have _h288 : Nonempty TopologyByExample.RealProjectivePlane := condition156
  have _h289 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition131
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact158 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic104 _ _ _ Shared02.fact327 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact159 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact157 fact158 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact160 : ¬(DiscreteTopology (sp2)) :=
  propLogic113 _ _ _ fact146 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact161 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact157 fact160 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact162 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic80 _ _ _ Shared02.fact314 fact135 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact163 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic105 _ _ _ Shared02.fact320 fact142 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact164 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h303 : Nontrivial TopologyByExample.RealProjectivePlane := condition153
  have _h304 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne := condition131
  propLogic94 _ _ _ _ Shared02.fact310 fact152 Shared02.fact317 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact165 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic105 _ _ _ Shared02.fact319 fact143 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact166 : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
private theorem fact167 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
private theorem fact168 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic7 _ _ fact167 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact169 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic190 _ _ _ fact166 fact168 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h2 := h2))
private theorem fact170 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic66 _ _ fact169 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.LexicographicIntegerOmegaOne)) (h1 := h1))
private theorem fact171 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic80 _ _ _ Shared02.fact311 fact170 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact173 : T1Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact324 fact144 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact174 : T2Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact323 fact126 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact175 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic9 _ _ fact129 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact176 : ¬(CompactSpace (sp2)) :=
  propLogic113 _ _ _ fact175 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact177 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic9 _ _ fact177 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic113 _ _ _ fact178 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact180 : ¬(Finite TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact181 : ¬(Finite (sp2)) :=
  propLogic113 _ _ _ fact180 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact182 : T0Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact322 fact145 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := by
  have h337 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h337
private theorem fact184 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h338 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition183
  propLogic68 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact185 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  have _h342 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition183
  propLogic67 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact186 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp6)))
private theorem fact187 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  have _h346 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition183
  propLogic63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact188 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  have _h349 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition183
  propLogic69 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact189 : T2Space TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.t2Space
private theorem fact190 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
private theorem fact191 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic99 _ _ _ fact189 fact190 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact192 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
private theorem fact193 : TopologyByExample.BihomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact194 : TopologyByExample.HomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact195 : TopologyByExample.HomogeneousSpace (sp6) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact196 : TopologyByExample.BihomogeneousSpace (sp6) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact197 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
private theorem fact198 : T1Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact199 : T0Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact200 : TotallySeparatedSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic13 _ _ _ fact197 fact199 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact201 : TotallySeparatedSpace (sp6) :=
  propLogic1 _ _ fact200 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact202 : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) :=
  propLogic13 _ _ _ fact201 fact195 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp6)))
private theorem fact203 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  have _h372 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := condition183
  propLogic70 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact204 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic7 _ _ fact195 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp6)))
private theorem fact205 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp6)))
private theorem fact206 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := by
  have h381 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h381
private theorem fact208 : ¬(Subsingleton TopologyByExample.NaturalsSupercontinuumPower) :=
  have _h382 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := condition207
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact209 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic10 _ _ _ fact192 fact208 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact210 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic11 _ _ fact209 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact211 : ZeroDimensionalSpace (sp6) :=
  propLogic1 _ _ fact197 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact212 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic13 _ _ _ fact211 fact205 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp6)))
private theorem fact213 : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) := TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
private theorem fact214 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic22 _ _ _ fact189 fact213 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact215 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic6 _ _ fact214 («conditional_rule.countable-power-separable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact216 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic66 _ _ fact215 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp6)) (h1 := h1))
private theorem fact217 : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) :=
  propLogic147 _ _ fact192 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact218 : T1Space (sp6) :=
  propLogic1 _ _ fact198 («conditional_rule.countable-power-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact219 : T2Space (sp6) :=
  propLogic1 _ _ fact189 («conditional_rule.countable-power-t2» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact220 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
private theorem fact221 : ¬(CompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic9 _ _ fact220 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact222 : ¬(CompactSpace (sp6)) :=
  propLogic6 _ _ fact221 («conditional_rule.countable-power-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact223 : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
private theorem fact224 : ¬(SecondCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact225 : ¬(IndiscreteTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic9 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact226 : ¬(PreconnectedSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic30 _ _ _ fact197 fact225 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact227 : ¬(PreconnectedSpace (sp6)) :=
  propLogic6 _ _ fact226 («conditional_rule.countable-power-connected» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact228 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact229 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic6 _ _ fact228 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact230 : ¬(DiscreteTopology (sp6)) :=
  propLogic3 _ _ fact208 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact231 : ¬(SecondCountableTopology (sp6)) :=
  propLogic6 _ _ fact224 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact232 : ¬(Finite (sp6)) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact233 : T0Space (sp6) :=
  propLogic1 _ _ fact199 («conditional_rule.countable-power-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic102 _ _ _ Shared00.fact156 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic55 _ _ Shared03.fact36 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (ℕ)))
private theorem fact236 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic110 _ _ _ fact235 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact237 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic55 _ _ Shared03.fact34 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (ℕ)))
private theorem fact238 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic110 _ _ _ fact237 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact239 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic55 _ _ Shared03.fact24 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (ℕ)))
private theorem fact240 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic110 _ _ _ fact239 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ)) :=
  propLogic55 _ _ Shared03.fact51 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic110 _ _ _ fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact243 : CompactSpace (OnePoint ℕ) :=
  propLogic54 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact244 : TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ) :=
  propLogic14 _ _ _ fact243 Shared00.fact169 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nontrivial TopologyByExample.FourPointCrown := by
  have h449 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h449
private theorem fact246 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h450 : Nontrivial TopologyByExample.FourPointCrown := condition245
  have _h451 : Nonempty (OnePoint ℕ) := condition19
  propLogic111 _ _ _ _ _ Shared00.fact147 fact17 Shared00.fact141 fact244 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h454 : Nontrivial TopologyByExample.FourPointCrown := condition245
  have _h455 : Nonempty (OnePoint ℕ) := condition19
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 fact17 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact248 : T0Space (sp7) :=
  propLogic105 _ _ _ Shared00.fact142 Shared00.fact166 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact249 : ¬(T1Space (sp7)) :=
  propLogic104 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact250 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition251 : Nonempty TopologyByExample.FourPointCrown := by
  have h465 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h465
private theorem fact252 : ¬(PreconnectedSpace (sp7)) :=
  have _h466 : Nonempty TopologyByExample.FourPointCrown := condition251
  have _h467 : Nonempty (OnePoint ℕ) := condition19
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic104 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact254 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact252 fact253 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact255 : ¬(DiscreteTopology (sp7)) :=
  propLogic104 _ _ _ Shared00.fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact256 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact252 fact255 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact257 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ) :=
  propLogic7 _ _ Shared03.fact38 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (ℕ)))
private theorem fact258 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic80 _ _ _ Shared00.fact153 fact257 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact259 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic104 _ _ _ Shared00.fact155 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact260 : TopologyByExample.AlmostDiscreteSpace (OnePoint ℕ) :=
  propLogic191 _ _ _ Shared03.fact22 Shared03.fact23 («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem fact261 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint ℕ)))
private theorem fact262 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h487 : Nontrivial TopologyByExample.FourPointCrown := condition245
  have _h488 : Nonempty (OnePoint ℕ) := condition19
  propLogic94 _ _ _ _ Shared00.fact147 fact17 fact261 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact263 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic104 _ _ _ Shared00.fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact264 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact158 fact31 Shared00.fact157 Shared00.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact265 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic104 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact266 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact265 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact267 : ¬(T2Space (sp7)) :=
  propLogic104 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact268 : CompactSpace (sp7) :=
  propLogic105 _ _ _ Shared00.fact140 fact243 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact269 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic104 _ _ _ Shared00.fact151 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact270 : ¬(Finite (OnePoint ℕ)) :=
  propLogic53 _ _ Shared03.fact23 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact271 : ¬(Finite (sp7)) :=
  propLogic113 _ _ _ fact270 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (OnePoint ℕ)))
private theorem fact272 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact273 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact274 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact275 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact276 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact277 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h519 : Nontrivial (CofiniteTopology ℕ) := condition93
  have _h520 : Nonempty (OnePoint ℕ) := condition19
  propLogic115 _ _ _ _ _ Shared01.fact14 fact17 Shared01.fact7 fact244 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact278 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h523 : Nontrivial (CofiniteTopology ℕ) := condition93
  have _h524 : Nonempty (OnePoint ℕ) := condition19
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact17 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact279 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact278 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact280 : ¬(PreconnectedSpace (sp8)) :=
  have _h530 : Nonempty (CofiniteTopology ℕ) := condition97
  have _h531 : Nonempty (OnePoint ℕ) := condition19
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact282 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact280 fact281 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact283 : ¬(DiscreteTopology (sp8)) :=
  propLogic89 _ _ _ Shared01.fact4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact284 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact280 fact283 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact285 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic19 _ _ _ Shared01.fact19 fact257 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact286 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ)) :=
  propLogic15 _ _ _ Shared00.fact165 Shared00.fact162 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact287 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic91 _ _ _ fact286 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact288 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h547 : Nontrivial (CofiniteTopology ℕ) := condition93
  have _h548 : Nonempty (OnePoint ℕ) := condition19
  propLogic94 _ _ _ _ Shared01.fact14 fact17 fact261 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact289 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ)) :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (OnePoint ℕ)))
private theorem fact290 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact289 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic189 _ _ _ _ _ _ _ Shared01.fact9 fact31 Shared00.fact165 Shared00.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact292 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact292 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact294 : T1Space (sp8) :=
  propLogic95 _ _ _ Shared01.fact1 Shared00.fact167 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact295 : ¬(T2Space (sp8)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact296 : CompactSpace (sp8) :=
  propLogic95 _ _ _ Shared01.fact6 fact243 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact297 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic89 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact298 : ¬(Finite (sp8)) :=
  propLogic89 _ _ _ Shared01.fact17 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
private theorem fact299 : T0Space (sp8) :=
  propLogic95 _ _ _ Shared01.fact2 Shared00.fact166 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h573 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp4)))
  have h572 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic53 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp4)) fact42 h573
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h575 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp4)))
  have h574 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp4)) fact44 h575
  exact h574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h577 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp4)))
  have h576 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic27 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) fact47 h577
  exact h576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h579 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp4)))
  have h578 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp4)) fact41 h579
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h581 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp4)))
  have h580 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact43 h581
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h583 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp4)))
  have h582 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic27 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp4)) fact48 h583
  exact h582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : Countable (sp1) := by
  have h587 : ((Countable (sp1)) ↔ (Countable (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable (sp4)))
  have h586 : Countable (sp1) := propLogic27 (Countable (sp1)) (Countable (sp4)) fact45 h587
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : BaireSpace (sp1) := by
  have h589 : (((BaireSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp1))))
  have h588 : BaireSpace (sp1) := propLogic54 (BaireSpace (sp1)) h589
  exact h588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(AlexandrovDiscrete (sp4)) := by
  have h592 : (AlexandrovDiscrete (sp4)) → (T1Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : AlexandrovDiscrete (sp4) := h1
    let : T1Space (sp4) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h591 : ¬(AlexandrovDiscrete (sp4)) := propLogic30 (AlexandrovDiscrete (sp4)) (DiscreteTopology (sp4)) (T1Space (sp4)) fact56 fact58 h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(AlexandrovDiscrete (sp1)) := by
  have h593 : (((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp4)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp4))))
  have h590 : ¬(AlexandrovDiscrete (sp1)) := propLogic55 (AlexandrovDiscrete (sp1)) (AlexandrovDiscrete (sp4)) fact308 h593
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h594 : (Countable (sp1)) → (BaireSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (AlexandrovDiscrete (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp1))
  have h585 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic183 (AlexandrovDiscrete (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact306 fact307 fact309 h594
  exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h595 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h584 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact310 h595
  exact h584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : T0Space (sp1) := by
  have h598 : ((T0Space (sp1)) ↔ (T0Space (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space (sp4)))
  have h597 : T0Space (sp1) := propLogic27 (T0Space (sp1)) (T0Space (sp4)) fact57 h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : TopologicalSpace.NoetherianSpace (sp1) := by
  have h601 : ((TopologicalSpace.NoetherianSpace (sp1)) ↔ (TopologicalSpace.NoetherianSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp1)) ↔ (TopologicalSpace.NoetherianSpace (sp4)))
  have h600 : TopologicalSpace.NoetherianSpace (sp1) := propLogic27 (TopologicalSpace.NoetherianSpace (sp1)) (TopologicalSpace.NoetherianSpace (sp4)) fact62 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(Finite (sp1)) := by
  have h603 : ((Finite (sp1)) ↔ (Finite (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite (sp4)))
  have h602 : ¬(Finite (sp1)) := propLogic53 (Finite (sp1)) (Finite (sp4)) fact63 h603
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(T1Space (sp1)) := by
  have h604 : (Countable (sp1)) → (T1Space (sp1)) → (TopologicalSpace.NoetherianSpace (sp1)) → (BaireSpace (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3 h4
    let : Countable (sp1) := h1
    let : T1Space (sp1) := h2
    let : TopologicalSpace.NoetherianSpace (sp1) := h3
    let : BaireSpace (sp1) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp1))
  have h599 : ¬(T1Space (sp1)) := propLogic192 (BaireSpace (sp1)) (Countable (sp1)) (Finite (sp1)) (TopologicalSpace.NoetherianSpace (sp1)) (T1Space (sp1)) fact306 fact313 fact307 fact314 h604
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h605 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h596 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic5 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact312 fact315 h605
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h607 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h606 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact316 h607
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h610 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h609 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic54 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h610
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Subsingleton (sp1)) := by
  have h612 : (Subsingleton (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp1))
  have h611 : ¬(Subsingleton (sp1)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (Subsingleton (sp1)) fact303 h612
  exact h611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h613 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h608 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic76 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact318 fact319 h613
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h615 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp4)))
  have h614 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic27 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) fact52 h615
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h617 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h616 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact310 h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.ScatteredSpace (sp4)) := by
  have h622 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.ScatteredSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.ScatteredSpace (sp4) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp4))
  have h621 : ¬(TopologyByExample.ScatteredSpace (sp4)) := propLogic31 (Finite (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) (TopologyByExample.ScatteredSpace (sp4)) fact62 fact63 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h623 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp4)))
  have h620 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic53 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace (sp4)) fact323 h623
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(DiscreteTopology (sp1)) := by
  have h624 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h619 : ¬(DiscreteTopology (sp1)) := propLogic9 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact324 h624
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h625 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h618 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic29 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact306 fact325 h625
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : CompactSpace (sp1) := by
  have h629 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace (sp4)))
  have h628 : CompactSpace (sp1) := propLogic27 (CompactSpace (sp1)) (CompactSpace (sp4)) fact66 h629
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(T2Space (sp1)) := by
  have h630 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h627 : ¬(T2Space (sp1)) := propLogic160 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact327 fact306 fact324 h630
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h631 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h626 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact312 fact328 h631
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.PathPreconnectedSpace (sp1) := by
  have h634 : (((TopologyByExample.PathPreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp4
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp1))))
  have h633 : TopologyByExample.PathPreconnectedSpace (sp1) := propLogic54 (TopologyByExample.PathPreconnectedSpace (sp1)) h634
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : PreconnectedSpace (sp1) := by
  have h635 : (TopologyByExample.PathPreconnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h632 : PreconnectedSpace (sp1) := propLogic7 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) fact330 h635
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h637 : (TopologicalSpace.MetrizableSpace (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp1))
  have h636 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic9 (TopologicalSpace.MetrizableSpace (sp1)) (T2Space (sp1)) fact328 h637
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h639 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp3)))
  have h638 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic53 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp3)) Shared01.fact103 h639
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h641 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp3)))
  have h640 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic53 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) Shared01.fact96 h641
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h643 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp3)))
  have h642 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic27 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp3)) Shared01.fact91 h643
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h645 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp3)))
  have h644 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic53 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) Shared01.fact79 h645
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h647 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp3)))
  have h646 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic27 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) Shared01.fact92 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h649 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp3)))
  have h648 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic27 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) Shared01.fact86 h649
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : Countable (sp0) := by
  have h653 : ((Countable (sp0)) ↔ (Countable (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp3)))
  have h652 : Countable (sp0) := propLogic27 (Countable (sp0)) (Countable (sp3)) Shared01.fact80 h653
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : BaireSpace (sp0) := by
  have h655 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h654 : BaireSpace (sp0) := propLogic54 (BaireSpace (sp0)) h655
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(AlexandrovDiscrete (sp3)) := by
  have h658 : (AlexandrovDiscrete (sp3)) → (T1Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : AlexandrovDiscrete (sp3) := h1
    let : T1Space (sp3) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h657 : ¬(AlexandrovDiscrete (sp3)) := propLogic30 (AlexandrovDiscrete (sp3)) (DiscreteTopology (sp3)) (T1Space (sp3)) Shared01.fact81 Shared01.fact93 h658
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(AlexandrovDiscrete (sp0)) := by
  have h659 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp3)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp3))))
  have h656 : ¬(AlexandrovDiscrete (sp0)) := propLogic55 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp3)) fact341 h659
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h660 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h651 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic183 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact339 fact340 fact342 h660
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h661 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h650 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact343 h661
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : T0Space (sp0) := by
  have h664 : ((T0Space (sp0)) ↔ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp3)))
  have h663 : T0Space (sp0) := propLogic27 (T0Space (sp0)) (T0Space (sp3)) Shared01.fact104 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologicalSpace.NoetherianSpace (sp0) := by
  have h667 : ((TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp0)) ↔ (TopologicalSpace.NoetherianSpace (sp3)))
  have h666 : TopologicalSpace.NoetherianSpace (sp0) := propLogic27 (TopologicalSpace.NoetherianSpace (sp0)) (TopologicalSpace.NoetherianSpace (sp3)) Shared01.fact82 h667
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(Finite (sp0)) := by
  have h669 : ((Finite (sp0)) ↔ (Finite (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp3)))
  have h668 : ¬(Finite (sp0)) := propLogic53 (Finite (sp0)) (Finite (sp3)) Shared01.fact83 h669
  exact h668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(T1Space (sp0)) := by
  have h670 : (Countable (sp0)) → (T1Space (sp0)) → (TopologicalSpace.NoetherianSpace (sp0)) → (BaireSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : T1Space (sp0) := h2
    let : TopologicalSpace.NoetherianSpace (sp0) := h3
    let : BaireSpace (sp0) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp0))
  have h665 : ¬(T1Space (sp0)) := propLogic192 (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (TopologicalSpace.NoetherianSpace (sp0)) (T1Space (sp0)) fact339 fact346 fact340 fact347 h670
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h671 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h662 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic5 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact345 fact348 h671
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h673 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h672 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact349 h673
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h676 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h675 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic54 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(Subsingleton (sp0)) := by
  have h678 : (Subsingleton (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp0))
  have h677 : ¬(Subsingleton (sp0)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (Subsingleton (sp0)) fact336 h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h679 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h674 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic76 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact351 fact352 h679
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h681 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp3)))
  have h680 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic27 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) fact73 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h683 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h682 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact343 h683
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h688 : (TopologicalSpace.NoetherianSpace (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) → (Finite (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp3) := h1
    let : TopologyByExample.ScatteredSpace (sp3) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp3))
  have h687 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic31 (Finite (sp3)) (TopologicalSpace.NoetherianSpace (sp3)) (TopologyByExample.ScatteredSpace (sp3)) Shared01.fact82 Shared01.fact83 h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h689 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp3)))
  have h686 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic53 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp3)) fact356 h689
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(DiscreteTopology (sp0)) := by
  have h690 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h685 : ¬(DiscreteTopology (sp0)) := propLogic9 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact357 h690
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h691 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h684 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic29 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact339 fact358 h691
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : CompactSpace (sp0) := by
  have h695 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp3)))
  have h694 : CompactSpace (sp0) := propLogic27 (CompactSpace (sp0)) (CompactSpace (sp3)) Shared01.fact85 h695
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(T2Space (sp0)) := by
  have h696 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h693 : ¬(T2Space (sp0)) := propLogic160 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact360 fact339 fact357 h696
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h697 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h692 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact345 fact361 h697
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h700 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp3
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h699 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic54 (TopologyByExample.PathPreconnectedSpace (sp0)) h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : PreconnectedSpace (sp0) := by
  have h701 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h698 : PreconnectedSpace (sp0) := propLogic7 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact363 h701
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h703 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h702 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic9 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact361 h703
  exact h702
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared03.fact219, Shared03.fact240, Shared03.fact241, Shared03.fact220, Shared03.fact252, Shared03.fact227, fact0, fact1, fact2, fact3, Shared03.fact245, Shared03.fact249, Shared03.fact247, Shared03.fact250, Shared03.fact239, fact4, Shared03.fact231, Shared03.fact226, Shared03.fact223, Shared03.fact230, Shared03.fact248, Shared03.fact244, Shared03.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared03.fact219) (dec_true Shared03.fact240) (dec_true Shared03.fact241) (dec_true Shared03.fact220) (dec_true Shared03.fact252) (dec_true Shared03.fact227) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false Shared03.fact245) (dec_false Shared03.fact249) (dec_true Shared03.fact247) (dec_false Shared03.fact250) (dec_false Shared03.fact239) (dec_false fact4) (dec_true Shared03.fact231) (dec_true Shared03.fact226) (dec_false Shared03.fact223) (dec_true Shared03.fact230) (dec_true Shared03.fact248) (dec_false Shared03.fact244) (dec_false Shared03.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared03.fact251, realises51⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared03.fact192, Shared03.fact204, Shared03.fact201, Shared03.fact193, Shared03.fact217, Shared03.fact197, fact7, fact6, fact8, fact9, Shared03.fact205, Shared03.fact209, Shared03.fact206, Shared03.fact213, Shared03.fact200, fact5, Shared03.fact216, Shared03.fact215, Shared03.fact196, fact10, Shared03.fact208, Shared03.fact199, Shared03.fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact192) (dec_true Shared03.fact204) (dec_true Shared03.fact201) (dec_true Shared03.fact193) (dec_true Shared03.fact217) (dec_true Shared03.fact197) (dec_true fact7) (dec_true fact6) (dec_true fact8) (dec_true fact9) (dec_true Shared03.fact205) (dec_true Shared03.fact209) (dec_true Shared03.fact206) (dec_true Shared03.fact213) (dec_true Shared03.fact200) (dec_true fact5) (dec_true Shared03.fact216) (dec_true Shared03.fact215) (dec_true Shared03.fact196) (dec_true fact10) (dec_true Shared03.fact208) (dec_true Shared03.fact199) (dec_true Shared03.fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared03.fact214, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact12, fact13, fact14, fact15, fact16, fact11, fact21, fact22, fact23, fact26, fact27, fact28, fact29, fact30, fact32, fact34, fact35, fact36, fact37, fact24, fact38, fact25, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact11) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_true fact27) (dec_false fact28) (dec_true fact29) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact24) (dec_true fact38) (dec_false fact25) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact40, realises59⟩
-- 00100110011100001011000: incidence-nonabelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨fact42, fact44, fact47, fact41, fact43, fact48, fact49, fact50, fact51, fact46, fact52, fact53, fact55, fact59, fact60, fact61, fact56, fact65, fact66, fact69, fact70, fact58, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false fact42) (dec_false fact44) (dec_true fact47) (dec_false fact41) (dec_false fact43) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact46) (dec_true fact52) (dec_true fact53) (dec_false fact55) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact56) (dec_false fact65) (dec_true fact66) (dec_true fact69) (dec_false fact70) (dec_false fact58) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, fact57, realises82⟩
-- 00101110011100001011000: incidence-nonabelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) := ⟨Shared01.fact103, Shared01.fact96, Shared01.fact91, Shared01.fact79, Shared01.fact92, Shared01.fact86, Shared01.fact95, fact71, fact72, Shared01.fact90, fact73, Shared01.fact102, Shared01.fact99, Shared01.fact105, fact74, fact75, Shared01.fact81, Shared01.fact106, Shared01.fact85, Shared01.fact89, Shared01.fact101, Shared01.fact93, Shared01.fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) = (fun i ↦ (855668 : Nat).testBit i.val) :=
  Core.mk_realises 855668 (dec_false Shared01.fact103) (dec_false Shared01.fact96) (dec_true Shared01.fact91) (dec_false Shared01.fact79) (dec_true Shared01.fact92) (dec_true Shared01.fact86) (dec_true Shared01.fact95) (dec_false fact71) (dec_false fact72) (dec_true Shared01.fact90) (dec_true fact73) (dec_true Shared01.fact102) (dec_false Shared01.fact99) (dec_false Shared01.fact105) (dec_false fact74) (dec_false fact75) (dec_true Shared01.fact81) (dec_false Shared01.fact106) (dec_true Shared01.fact85) (dec_true Shared01.fact89) (dec_false Shared01.fact101) (dec_false Shared01.fact93) (dec_false Shared01.fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855668 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic), inferInstance, Shared01.fact104, realises83⟩
-- 00000000001010001000000: sum(cofinite-naturals, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨fact76, fact77, fact78, fact79, fact80, fact89, fact95, fact96, fact100, fact102, fact104, fact106, fact108, fact110, fact114, fact116, fact117, fact118, fact120, fact98, fact121, fact101, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (70656 : Nat).testBit i.val) :=
  Core.mk_realises 70656 (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact89) (dec_false fact95) (dec_false fact96) (dec_false fact100) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_false fact114) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact120) (dec_false fact98) (dec_false fact121) (dec_false fact101) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70656 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact124, realises101⟩
-- 00000000001111101100000: sum(real-projective-plane, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact134, fact140, fact141, fact148, fact149, fact150, fact154, fact155, fact159, fact161, fact162, fact163, fact164, fact165, fact171, fact172, fact173, fact174, fact176, fact157, fact179, fact160, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (228352 : Nat).testBit i.val) :=
  Core.mk_realises 228352 (dec_false fact134) (dec_false fact140) (dec_false fact141) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact154) (dec_false fact155) (dec_false fact159) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact176) (dec_false fact157) (dec_false fact179) (dec_false fact160) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (228352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, fact182, realises118⟩
-- 00000011101101111100000: countable-power(naturals-supercontinuum-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T1Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T2Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(CompactSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(Finite (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) := ⟨fact184, fact186, fact185, fact187, fact188, fact191, fact195, fact196, fact202, fact203, fact204, fact205, fact210, fact212, fact216, fact217, fact218, fact219, fact222, fact227, fact229, fact230, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)) = (fun i ↦ (257472 : Nat).testBit i.val) :=
  Core.mk_realises 257472 (dec_false fact184) (dec_false fact186) (dec_false fact185) (dec_false fact187) (dec_false fact188) (dec_false fact191) (dec_true fact195) (dec_true fact196) (dec_true fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact210) (dec_true fact212) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_false fact222) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257472 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.NaturalsSupercontinuumPower)), inferInstance, fact233, realises123⟩
-- 00000100001010000010000: sum(four-point-crown, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)))) := ⟨fact234, fact236, fact238, fact240, fact242, fact246, fact247, fact250, fact254, fact256, fact258, fact259, fact262, fact263, fact264, fact266, fact249, fact267, fact268, fact252, fact269, fact255, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)) = (fun i ↦ (267296 : Nat).testBit i.val) :=
  Core.mk_realises 267296 (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_true fact246) (dec_false fact247) (dec_false fact250) (dec_false fact254) (dec_false fact256) (dec_true fact258) (dec_false fact259) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact266) (dec_false fact249) (dec_false fact267) (dec_true fact268) (dec_false fact252) (dec_false fact269) (dec_false fact255) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (OnePoint ℕ)), inferInstance, fact248, realises144⟩
-- 00000100001010001010000: sum(cofinite-naturals, opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)))) := ⟨fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact282, fact284, fact285, fact287, fact288, fact290, fact291, fact293, fact294, fact295, fact296, fact280, fact297, fact283, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)) = (fun i ↦ (332832 : Nat).testBit i.val) :=
  Core.mk_realises 332832 (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact282) (dec_false fact284) (dec_true fact285) (dec_false fact287) (dec_true fact288) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_true fact296) (dec_false fact280) (dec_false fact297) (dec_false fact283) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (332832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint ℕ)), inferInstance, fact299, realises146⟩
-- 00100100001010000011000: closed-extension(incidence-nonabelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := ⟨fact300, fact301, fact302, fact303, fact304, fact305, fact311, fact316, fact317, fact320, fact321, fact310, fact318, fact322, fact326, fact329, fact315, fact328, fact327, fact331, fact332, fact325, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) = (fun i ↦ (791588 : Nat).testBit i.val) :=
  Core.mk_realises 791588 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact311) (dec_false fact316) (dec_false fact317) (dec_false fact320) (dec_true fact321) (dec_false fact310) (dec_true fact318) (dec_false fact322) (dec_false fact326) (dec_false fact329) (dec_false fact315) (dec_false fact328) (dec_true fact327) (dec_true fact331) (dec_false fact332) (dec_false fact325) (dec_false fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791588 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)), inferInstance, fact312, realises168⟩
-- 00101100001010000011000: closed-extension(incidence-nonabelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) := ⟨fact333, fact334, fact335, fact336, fact337, fact338, fact344, fact349, fact350, fact353, fact354, fact343, fact351, fact355, fact359, fact362, fact348, fact361, fact360, fact364, fact365, fact358, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) = (fun i ↦ (791604 : Nat).testBit i.val) :=
  Core.mk_realises 791604 (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_false fact344) (dec_false fact349) (dec_false fact350) (dec_false fact353) (dec_true fact354) (dec_false fact343) (dec_true fact351) (dec_false fact355) (dec_false fact359) (dec_false fact362) (dec_false fact348) (dec_false fact361) (dec_true fact360) (dec_true fact364) (dec_false fact365) (dec_false fact358) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)), inferInstance, fact345, realises169⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
