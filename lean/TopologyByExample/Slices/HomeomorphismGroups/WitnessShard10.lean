/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.RightOrderTopologies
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp1 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nontrivial TopologyByExample.RigidDendrite := by
  have h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℕ := by
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  exact h14
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic35 _ _ _ _ _ Shared03.fact56 Shared02.fact28 Shared03.fact53 Shared02.fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact56 Shared02.fact28 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic12 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp1)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic54 _ _ _ Shared03.fact77 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact15 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h36 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h37 : Nonempty ℕ := condition6
  propLogic38 _ _ _ _ Shared03.fact56 Shared02.fact28 Shared03.fact68 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic54 _ _ _ Shared03.fact73 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h42 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h43 : Nonempty ℕ := condition6
  propLogic100 _ _ _ _ Shared03.fact56 Shared02.fact28 Shared03.fact71 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact16 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h48 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h49 : Nonempty ℕ := condition6
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact61 Shared02.fact21 Shared03.fact56 Shared02.fact28 Shared03.fact62 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic12 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact21 : T1Space (sp1) :=
  propLogic39 _ _ _ Shared03.fact66 Shared02.fact24 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact22 : T2Space (sp1) :=
  propLogic39 _ _ _ Shared03.fact52 Shared02.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : ¬(CompactSpace (sp1)) :=
  propLogic36 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic39 _ _ _ Shared03.fact72 Shared02.fact16 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : ¬(DiscreteTopology (sp1)) :=
  propLogic54 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp1)) :=
  propLogic36 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp1) :=
  propLogic39 _ _ _ Shared03.fact74 Shared02.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic97 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty Bool := by
  have h71 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h71
  have h70 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h71
    exact (inferInstance))
  exact h70
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h72 : Nonempty Bool := condition29
  have _h73 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic125 _ _ _ _ _ Shared02.fact36 Shared02.fact41 Shared03.fact63 Shared03.fact70 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h76 : Nonempty Bool := condition29
  have _h77 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic67 _ _ _ _ _ Shared02.fact36 Shared02.fact42 Shared03.fact64 Shared03.fact70 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h80 : Nonempty Bool := condition29
  have _h81 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic67 _ _ _ _ _ Shared02.fact36 Shared02.fact31 Shared03.fact50 Shared03.fact70 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h84 : Nonempty Bool := condition29
  have _h85 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared02.fact36 Shared02.fact56 Shared03.fact75 Shared03.fact70 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h88 : Nonempty Bool := condition29
  have _h89 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic67 _ _ _ _ _ Shared02.fact36 Shared02.fact37 Shared03.fact53 Shared03.fact70 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h92 : Nonempty Bool := condition29
  have _h93 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic68 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact57 Shared03.fact56 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic12 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact37 : ¬(PreconnectedSpace (sp0)) :=
  have _h99 : Nonempty Bool := condition29
  have _h100 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact77 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic55 _ _ _ fact37 fact38 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact40 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact35 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h108 : Nonempty Bool := condition29
  have _h109 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic115 _ _ _ _ Shared02.fact36 Shared03.fact70 Shared03.fact68 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic36 _ _ _ Shared03.fact73 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h114 : Nonempty Bool := condition29
  have _h115 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic76 _ _ _ _ Shared02.fact36 Shared03.fact71 Shared03.fact70 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact42 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact45 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ Shared02.fact52 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h122 : Nonempty Bool := condition29
  have _h123 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ fact45 Shared03.fact61 Shared02.fact57 Shared03.fact56 Shared03.fact62 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact48 : T1Space (sp0) :=
  propLogic39 _ _ _ Shared02.fact55 Shared03.fact66 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : T2Space (sp0) :=
  propLogic39 _ _ _ Shared02.fact54 Shared03.fact52 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : CompactSpace (sp0) :=
  propLogic39 _ _ _ Shared02.fact35 Shared03.fact51 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic39 _ _ _ Shared02.fact47 Shared03.fact72 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(DiscreteTopology (sp0)) :=
  propLogic36 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(Finite (sp0)) :=
  propLogic36 _ _ _ Shared03.fact67 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : T0Space (sp0) :=
  propLogic39 _ _ _ Shared02.fact53 Shared03.fact74 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact56 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact57 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact58 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact59 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact60 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact61 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h153 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h153
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h153
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ _ fact55 fact61 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact63 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact64 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h159 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h159
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h159
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact65 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic128 _ _ _ _ fact64 fact55 fact61 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact66 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact62 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact69 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h170 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h170
  have h171 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h170
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h171
  have h172 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h172
  have h173 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h173
  have h174 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h170
    let h_nonempty := h171
    let h_no_bot := h172
    let h_countable := h173
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h170
    let h_nonempty := h171
    let h_no_bot := h172
    let h_countable := h173
    let h_countable_coinitial := h174
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact70 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic37 _ _ _ fact56 fact71 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ _ fact55 fact61 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact74 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic16 _ _ _ fact55 fact61 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact75 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact73 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact76 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h187 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h187
  (by
    let X := ℕᵒᵈ
    let h_countable := h187
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact77 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h189 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h189
  have h190 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h189
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h189
    let h_countable_cofinal_below := h190
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact78 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic123 _ _ _ fact78 fact73 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ _ fact74 fact61 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact82 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact83 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ fact81 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact87 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic17 _ _ _ fact74 fact61 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic102 _ _ _ Shared03.fact64 Shared03.fact60 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ fact88 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact90 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic103 _ _ _ _ Shared03.fact50 Shared03.fact74 Shared03.fact65 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact91 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic9 _ _ fact88 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact92 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic103 _ _ _ _ Shared03.fact50 Shared03.fact74 Shared03.fact65 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic17 _ _ _ Shared03.fact71 Shared03.fact69 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact11, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_false fact23) (dec_false fact11) (dec_true fact24) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact27, realises9⟩
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact28, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact39, fact40, fact41, fact42, fact43, fact44, fact46, fact47, fact48, fact49, fact50, fact37, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact28) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_false fact37) (dec_true fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact54, realises44⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact55, fact56, fact57, fact58, fact59, fact60, fact62, fact66, fact67, fact68, fact72, fact73, fact74, fact75, fact79, fact80, fact65, fact81, fact70, fact85, fact86, fact87, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_false fact62) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact79) (dec_false fact80) (dec_false fact65) (dec_false fact81) (dec_false fact70) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact63, realises48⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared03.fact49, Shared03.fact63, Shared03.fact64, Shared03.fact50, Shared03.fact75, Shared03.fact53, fact88, fact89, fact90, fact91, Shared03.fact68, Shared03.fact73, Shared03.fact71, fact92, Shared03.fact62, fact93, Shared03.fact66, Shared03.fact52, Shared03.fact51, Shared03.fact56, Shared03.fact72, Shared03.fact65, Shared03.fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared03.fact49) (dec_true Shared03.fact63) (dec_true Shared03.fact64) (dec_true Shared03.fact50) (dec_true Shared03.fact75) (dec_true Shared03.fact53) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false Shared03.fact68) (dec_false Shared03.fact73) (dec_true Shared03.fact71) (dec_false fact92) (dec_false Shared03.fact62) (dec_false fact93) (dec_true Shared03.fact66) (dec_true Shared03.fact52) (dec_true Shared03.fact51) (dec_true Shared03.fact56) (dec_true Shared03.fact72) (dec_false Shared03.fact65) (dec_false Shared03.fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared03.fact74, realises53⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
