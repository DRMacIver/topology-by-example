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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private noncomputable abbrev sp1 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private noncomputable abbrev sp2 := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic48 _ _ _ Shared03.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty Bool := by
  have h5 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h5
  have h4 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h5
    exact (inferInstance))
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.RigidDendrite := by
  have h7 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h7
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h6 : Nonempty Bool := condition1
  have _h8 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic109 _ _ _ _ _ Shared03.fact4 Shared03.fact10 Shared03.fact61 Shared03.fact68 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact4 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h11 : Nonempty Bool := condition1
  have _h12 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic74 _ _ _ _ _ Shared03.fact4 Shared03.fact11 Shared03.fact62 Shared03.fact68 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
private theorem fact6 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h15 : Nonempty Bool := condition1
  have _h16 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic74 _ _ _ _ _ Shared03.fact4 fact5 Shared03.fact48 Shared03.fact68 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact7 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h19 : Nonempty Bool := condition1
  have _h20 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic110 _ _ _ _ _ Shared03.fact4 Shared03.fact26 Shared03.fact73 Shared03.fact68 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact8 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h23 : Nonempty Bool := condition1
  have _h24 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic74 _ _ _ _ _ Shared03.fact4 Shared03.fact5 Shared03.fact51 Shared03.fact68 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial TopologyByExample.RigidDendrite := by
  have h28 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h28
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h27 : Nonempty Bool := condition1
  have _h29 : Nontrivial TopologyByExample.RigidDendrite := condition9
  propLogic75 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact27 Shared03.fact54 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact12 : ¬(PreconnectedSpace (sp2)) :=
  have _h35 : Nonempty Bool := condition1
  have _h36 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact75 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic57 _ _ _ fact12 fact13 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact15 : ¬(DiscreteTopology (sp2)) :=
  propLogic76 _ _ _ Shared03.fact63 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic44 _ _ _ fact12 fact15 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h46 : Nonempty Bool := condition1
  have _h47 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic111 _ _ _ _ Shared03.fact4 Shared03.fact68 Shared03.fact66 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact18 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic76 _ _ _ Shared03.fact71 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact19 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h52 : Nonempty Bool := condition1
  have _h53 : Nonempty TopologyByExample.RigidDendrite := condition2
  propLogic93 _ _ _ _ Shared03.fact4 Shared03.fact69 Shared03.fact68 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h58 : Nonempty Bool := condition1
  have _h59 : Nontrivial TopologyByExample.RigidDendrite := condition9
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact22 Shared03.fact59 Shared03.fact27 Shared03.fact54 Shared03.fact60 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact23 : T1Space (sp2) :=
  propLogic52 _ _ _ Shared03.fact25 Shared03.fact64 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : T2Space (sp2) :=
  propLogic52 _ _ _ Shared03.fact24 Shared03.fact50 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact25 : CompactSpace (sp2) :=
  propLogic52 _ _ _ Shared03.fact3 Shared03.fact49 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic52 _ _ _ Shared03.fact16 Shared03.fact70 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic76 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact28 : T0Space (sp2) :=
  propLogic52 _ _ _ Shared03.fact23 Shared03.fact72 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact29 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic22 _ _ _ Shared02.fact49 Shared02.fact41 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic14 _ _ _ Shared02.fact45 Shared02.fact38 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact32 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact33 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact34 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic6 _ _ Shared02.fact47 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic105 _ _ _ Shared02.fact35 Shared02.fact41 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact36 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic14 _ _ _ Shared02.fact45 Shared02.fact39 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact37 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ Shared03.fact4 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem fact38 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic23 _ _ _ Shared03.fact15 fact5 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic66 _ _ _ Shared03.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nontrivial TopologyByExample.FourPointCrown := by
  have h96 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h96
private theorem fact41 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h97 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h98 : Nonempty Bool := condition1
  propLogic113 _ _ _ _ _ Shared02.fact34 Shared03.fact27 Shared02.fact36 Shared03.fact10 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact42 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h101 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h102 : Nonempty Bool := condition1
  propLogic113 _ _ _ _ _ Shared02.fact34 Shared03.fact27 Shared02.fact37 Shared03.fact11 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact43 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h105 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h106 : Nonempty Bool := condition1
  propLogic114 _ _ _ _ _ Shared02.fact34 Shared03.fact27 fact29 fact5 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact44 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h109 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h110 : Nonempty Bool := condition1
  propLogic113 _ _ _ _ _ Shared02.fact34 Shared03.fact27 Shared02.fact44 Shared03.fact26 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact45 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h113 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h114 : Nonempty Bool := condition1
  propLogic114 _ _ _ _ _ Shared02.fact34 Shared03.fact27 Shared02.fact33 Shared03.fact5 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h117 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h118 : Nonempty Bool := condition1
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact34 Shared03.fact27 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact47 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact45 Shared03.fact23 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact48 : ¬(T1Space (sp0)) :=
  propLogic70 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ _ fact47 fact48 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.FourPointCrown := by
  have h128 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h128
private theorem fact51 : ¬(PreconnectedSpace (sp0)) :=
  have _h129 : Nonempty TopologyByExample.FourPointCrown := condition50
  have _h130 : Nonempty Bool := condition1
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact51 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact53 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic57 _ _ _ fact51 fact52 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact54 : ¬(DiscreteTopology (sp0)) :=
  propLogic70 _ _ _ Shared02.fact41 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic44 _ _ _ fact51 fact54 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic31 _ _ _ Shared02.fact42 Shared03.fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic72 _ _ _ Shared02.fact43 Shared03.fact14 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic116 _ _ _ _ _ _ _ Shared02.fact50 Shared03.fact21 Shared02.fact49 Shared02.fact41 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact61 : ¬(T2Space (sp0)) :=
  propLogic70 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact62 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ _ fact47 fact61 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact63 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact32 Shared03.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic70 _ _ _ Shared02.fact40 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact65 : Finite (sp0) :=
  propLogic67 _ _ _ Shared02.fact31 Shared03.fact2 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact48 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67 : Nonempty Unit := by
  have h163 : Nonempty Unit := inferInstance
  exact h163
private theorem fact68 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h162 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h164 : Nonempty Unit := condition67
  propLogic117 _ _ _ _ _ Shared02.fact34 Shared02.fact77 Shared02.fact36 Shared02.fact64 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact69 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h167 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h168 : Nonempty Unit := condition67
  propLogic117 _ _ _ _ _ Shared02.fact34 Shared02.fact77 Shared02.fact37 Shared02.fact61 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact70 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h171 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h172 : Nonempty Unit := condition67
  propLogic85 _ _ _ _ _ Shared02.fact34 Shared02.fact77 fact29 Shared02.fact53 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact71 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h175 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h176 : Nonempty Unit := condition67
  propLogic117 _ _ _ _ _ Shared02.fact34 Shared02.fact77 Shared02.fact44 Shared02.fact76 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h179 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h180 : Nonempty Unit := condition67
  propLogic85 _ _ _ _ _ Shared02.fact34 Shared02.fact77 Shared02.fact33 Shared02.fact57 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h183 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h184 : Nonempty Unit := condition67
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact34 Shared02.fact77 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact74 : T0Space (sp1) :=
  propLogic52 _ _ _ Shared02.fact45 Shared02.fact73 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact75 : ¬(T1Space (sp1)) :=
  propLogic60 _ _ _ Shared02.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact77 : ¬(PreconnectedSpace (sp1)) :=
  have _h194 : Nonempty TopologyByExample.FourPointCrown := condition50
  have _h195 : Nonempty Unit := condition67
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact78 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact51 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact79 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic57 _ _ _ fact77 fact78 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact80 : ¬(DiscreteTopology (sp1)) :=
  propLogic60 _ _ _ Shared02.fact41 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic44 _ _ _ fact77 fact80 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact82 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic77 _ _ _ Shared02.fact42 Shared02.fact65 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact83 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact84 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h209 : Nontrivial TopologyByExample.FourPointCrown := condition40
  have _h210 : Nonempty Unit := condition67
  propLogic59 _ _ _ _ Shared02.fact34 Shared02.fact77 Shared02.fact66 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact85 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic118 _ _ _ _ _ _ _ Shared02.fact50 Shared02.fact70 Shared02.fact49 Shared02.fact41 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact87 : ¬(T2Space (sp1)) :=
  propLogic60 _ _ _ Shared02.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ _ fact74 fact87 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact89 : CompactSpace (sp1) :=
  propLogic52 _ _ _ Shared02.fact32 Shared02.fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact90 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact40 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact91 : Finite (sp1) :=
  propLogic52 _ _ _ Shared02.fact31 Shared02.fact63 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact0, fact3, fact4, fact6, fact7, fact8, fact10, fact11, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact12, fact26, fact15, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact0) (dec_true fact3) (dec_true fact4) (dec_true fact6) (dec_true fact7) (dec_true fact8) (dec_false fact10) (dec_false fact11) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_true fact25) (dec_false fact12) (dec_true fact26) (dec_false fact15) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact28, realises44⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared02.fact48, Shared02.fact36, Shared02.fact37, fact29, Shared02.fact44, Shared02.fact33, fact30, fact31, fact32, fact33, Shared02.fact42, Shared02.fact47, Shared02.fact43, fact34, fact35, fact36, Shared02.fact38, Shared02.fact39, Shared02.fact32, Shared02.fact34, Shared02.fact40, Shared02.fact41, Shared02.fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared02.fact48) (dec_true Shared02.fact36) (dec_true Shared02.fact37) (dec_true fact29) (dec_true Shared02.fact44) (dec_true Shared02.fact33) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true Shared02.fact42) (dec_false Shared02.fact47) (dec_false Shared02.fact43) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false Shared02.fact38) (dec_false Shared02.fact39) (dec_true Shared02.fact32) (dec_true Shared02.fact34) (dec_false Shared02.fact40) (dec_false Shared02.fact41) (dec_true Shared02.fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared02.fact45, realises45⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared03.fact19, Shared03.fact10, Shared03.fact11, fact5, Shared03.fact26, Shared03.fact5, Shared03.fact15, Shared03.fact1, fact37, fact38, Shared03.fact13, Shared03.fact18, Shared03.fact14, Shared03.fact17, Shared03.fact9, Shared03.fact0, Shared03.fact25, Shared03.fact24, Shared03.fact3, Shared03.fact8, Shared03.fact16, Shared03.fact4, Shared03.fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared03.fact19) (dec_true Shared03.fact10) (dec_true Shared03.fact11) (dec_true fact5) (dec_true Shared03.fact26) (dec_true Shared03.fact5) (dec_true Shared03.fact15) (dec_true Shared03.fact1) (dec_true fact37) (dec_true fact38) (dec_true Shared03.fact13) (dec_true Shared03.fact18) (dec_false Shared03.fact14) (dec_true Shared03.fact17) (dec_true Shared03.fact9) (dec_true Shared03.fact0) (dec_true Shared03.fact25) (dec_true Shared03.fact24) (dec_true Shared03.fact3) (dec_false Shared03.fact8) (dec_true Shared03.fact16) (dec_true Shared03.fact4) (dec_true Shared03.fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact23, realises47⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact39, fact41, fact42, fact43, fact44, fact45, fact46, fact49, fact53, fact55, fact56, fact57, fact58, fact59, fact60, fact62, fact48, fact61, fact63, fact51, fact64, fact54, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact39) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46) (dec_false fact49) (dec_false fact53) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact48) (dec_false fact61) (dec_true fact63) (dec_false fact51) (dec_false fact64) (dec_false fact54) (dec_true fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact47, realises67⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact66, fact68, fact69, fact70, fact71, fact72, fact73, fact76, fact79, fact81, fact82, fact83, fact84, fact85, fact86, fact88, fact75, fact87, fact89, fact77, fact90, fact80, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact66) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact76) (dec_false fact79) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_false fact75) (dec_false fact87) (dec_true fact89) (dec_false fact77) (dec_false fact90) (dec_false fact80) (dec_true fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact74, realises68⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
