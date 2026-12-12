/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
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
Generated witness proof shard 04 for explicit study spaces.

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
private theorem fact0 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic17 _ _ _ Shared03.fact45 Shared03.fact37 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact34 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ Shared03.fact43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact6 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic90 _ _ _ Shared03.fact31 Shared03.fact37 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic1 _ _ _ Shared03.fact41 Shared03.fact35 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact8 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ Shared03.fact5 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem fact9 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic18 _ _ _ Shared03.fact15 Shared03.fact0 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact10 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic68 _ _ _ Shared03.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nontrivial TopologyByExample.FourPointCrown := by
  have h22 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nonempty Bool := by
  have h25 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h25
  have h24 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h25
    exact (inferInstance))
  exact h24
private theorem fact13 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h23 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h26 : Nonempty Bool := condition12
  propLogic94 _ _ _ _ _ Shared03.fact30 Shared03.fact26 Shared03.fact32 Shared03.fact10 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact14 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h29 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h30 : Nonempty Bool := condition12
  propLogic94 _ _ _ _ _ Shared03.fact30 Shared03.fact26 Shared03.fact33 Shared03.fact11 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact15 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h33 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h34 : Nonempty Bool := condition12
  propLogic95 _ _ _ _ _ Shared03.fact30 Shared03.fact26 fact0 Shared03.fact0 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact16 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h37 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h38 : Nonempty Bool := condition12
  propLogic94 _ _ _ _ _ Shared03.fact30 Shared03.fact26 Shared03.fact40 Shared03.fact25 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact17 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h41 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h42 : Nonempty Bool := condition12
  propLogic95 _ _ _ _ _ Shared03.fact30 Shared03.fact26 Shared03.fact29 Shared03.fact6 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact18 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h45 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h46 : Nonempty Bool := condition12
  propLogic96 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact30 Shared03.fact26 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact19 : T0Space (sp0) :=
  propLogic52 _ _ _ Shared03.fact41 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact20 : ¬(T1Space (sp0)) :=
  propLogic60 _ _ _ Shared03.fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact21 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition22 : Nonempty TopologyByExample.FourPointCrown := by
  have h56 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h56
private theorem fact23 : ¬(PreconnectedSpace (sp0)) :=
  have _h57 : Nonempty TopologyByExample.FourPointCrown := condition22
  have _h58 : Nonempty Bool := condition12
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact24 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact47 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact25 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic57 _ _ _ fact23 fact24 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic21 _ _ _ Shared03.fact38 Shared03.fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact43 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic58 _ _ _ Shared03.fact39 Shared03.fact14 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic97 _ _ _ _ _ _ _ Shared03.fact46 Shared03.fact21 Shared03.fact45 Shared03.fact37 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact32 : ¬(T2Space (sp0)) :=
  propLogic60 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic1 _ _ _ fact19 fact32 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact34 : CompactSpace (sp0) :=
  propLogic52 _ _ _ Shared03.fact28 Shared03.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact36 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact36 : ¬(DiscreteTopology (sp0)) :=
  propLogic60 _ _ _ Shared03.fact37 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact37 : Finite (sp0) :=
  propLogic52 _ _ _ Shared03.fact27 Shared03.fact3 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty Unit := by
  have h91 : Nonempty Unit := inferInstance
  exact h91
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h90 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h92 : Nonempty Unit := condition39
  propLogic99 _ _ _ _ _ Shared03.fact30 Shared01.fact83 Shared03.fact32 Shared01.fact70 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h95 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h96 : Nonempty Unit := condition39
  propLogic99 _ _ _ _ _ Shared03.fact30 Shared01.fact83 Shared03.fact33 Shared01.fact67 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h99 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h100 : Nonempty Unit := condition39
  propLogic100 _ _ _ _ _ Shared03.fact30 Shared01.fact83 fact0 Shared01.fact59 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h103 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h104 : Nonempty Unit := condition39
  propLogic99 _ _ _ _ _ Shared03.fact30 Shared01.fact83 Shared03.fact40 Shared01.fact82 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h107 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h108 : Nonempty Unit := condition39
  propLogic100 _ _ _ _ _ Shared03.fact30 Shared01.fact83 Shared03.fact29 Shared01.fact63 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h111 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h112 : Nonempty Unit := condition39
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact30 Shared01.fact83 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact46 : T0Space (sp1) :=
  propLogic66 _ _ _ Shared03.fact41 Shared01.fact79 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact47 : ¬(T1Space (sp1)) :=
  propLogic72 _ _ _ Shared03.fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact49 : ¬(PreconnectedSpace (sp1)) :=
  have _h122 : Nonempty TopologyByExample.FourPointCrown := condition22
  have _h123 : Nonempty Unit := condition39
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact50 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic72 _ _ _ Shared03.fact47 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic57 _ _ _ fact49 fact50 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic65 _ _ _ Shared03.fact38 Shared01.fact71 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact54 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic72 _ _ _ Shared03.fact43 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact55 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h135 : Nontrivial TopologyByExample.FourPointCrown := condition11
  have _h136 : Nonempty Unit := condition39
  propLogic102 _ _ _ _ Shared03.fact30 Shared01.fact83 Shared01.fact72 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact56 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic103 _ _ _ _ _ _ _ Shared03.fact46 Shared01.fact76 Shared03.fact45 Shared03.fact37 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact58 : ¬(T2Space (sp1)) :=
  propLogic72 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ _ fact46 fact58 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact60 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact28 Shared01.fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact61 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic72 _ _ _ Shared03.fact36 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact62 : ¬(DiscreteTopology (sp1)) :=
  propLogic72 _ _ _ Shared03.fact37 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact63 : Finite (sp1) :=
  propLogic66 _ _ _ Shared03.fact27 Shared01.fact69 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared03.fact44, Shared03.fact32, Shared03.fact33, fact0, Shared03.fact40, Shared03.fact29, fact1, fact2, fact3, fact4, Shared03.fact38, Shared03.fact43, Shared03.fact39, fact5, fact6, fact7, Shared03.fact34, Shared03.fact35, Shared03.fact28, Shared03.fact30, Shared03.fact36, Shared03.fact37, Shared03.fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared03.fact44) (dec_true Shared03.fact32) (dec_true Shared03.fact33) (dec_true fact0) (dec_true Shared03.fact40) (dec_true Shared03.fact29) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared03.fact38) (dec_false Shared03.fact43) (dec_false Shared03.fact39) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false Shared03.fact34) (dec_false Shared03.fact35) (dec_true Shared03.fact28) (dec_true Shared03.fact30) (dec_false Shared03.fact36) (dec_false Shared03.fact37) (dec_true Shared03.fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared03.fact41, realises45⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared03.fact19, Shared03.fact10, Shared03.fact11, Shared03.fact0, Shared03.fact25, Shared03.fact6, Shared03.fact15, Shared03.fact2, fact8, fact9, Shared03.fact13, Shared03.fact18, Shared03.fact14, Shared03.fact17, Shared03.fact9, Shared03.fact1, Shared03.fact24, Shared03.fact23, Shared03.fact4, Shared03.fact8, Shared03.fact16, Shared03.fact5, Shared03.fact3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared03.fact19) (dec_true Shared03.fact10) (dec_true Shared03.fact11) (dec_true Shared03.fact0) (dec_true Shared03.fact25) (dec_true Shared03.fact6) (dec_true Shared03.fact15) (dec_true Shared03.fact2) (dec_true fact8) (dec_true fact9) (dec_true Shared03.fact13) (dec_true Shared03.fact18) (dec_false Shared03.fact14) (dec_true Shared03.fact17) (dec_true Shared03.fact9) (dec_true Shared03.fact1) (dec_true Shared03.fact24) (dec_true Shared03.fact23) (dec_true Shared03.fact4) (dec_false Shared03.fact8) (dec_true Shared03.fact16) (dec_true Shared03.fact5) (dec_true Shared03.fact3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact22, realises47⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact10, fact13, fact14, fact15, fact16, fact17, fact18, fact21, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact33, fact20, fact32, fact34, fact23, fact35, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact10) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_false fact21) (dec_false fact25) (dec_false fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact33) (dec_false fact20) (dec_false fact32) (dec_true fact34) (dec_false fact23) (dec_false fact35) (dec_false fact36) (dec_true fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact19, realises66⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact38, fact40, fact41, fact42, fact43, fact44, fact45, fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact59, fact47, fact58, fact60, fact49, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact38) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact47) (dec_false fact58) (dec_true fact60) (dec_false fact49) (dec_false fact61) (dec_false fact62) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact46, realises67⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
