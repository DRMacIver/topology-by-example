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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)
private noncomputable abbrev sp1 := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact2 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic8 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact5 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact7 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
private theorem fact8 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic19 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact9 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
private theorem fact10 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic26 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact13 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic0 _ _ _ fact7 fact13 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic22 _ _ _ fact16 fact10 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact19 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic17 _ _ _ fact7 fact13 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact20 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic18 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact21 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact22 : Countable TopologyByExample.SierpinskiCube :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic87 _ _ _ fact22 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
private theorem fact24 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic0 _ _ _ fact7 fact24 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact26 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact27 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic12 _ _ fact24 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty Unit := by
  have h46 : Nonempty Unit := inferInstance
  exact h46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nontrivial TopologyByExample.RigidDendrite := by
  have h48 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h48
private theorem fact30 : TopologyByExample.RigidSpace (sp2) :=
  have _h47 : Nonempty Unit := condition28
  have _h49 : Nontrivial TopologyByExample.RigidDendrite := condition29
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact60 Shared03.fact56 Shared01.fact35 Shared03.fact49 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition31 : Nonempty TopologyByExample.RigidDendrite := by
  have h53 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h53
private theorem fact32 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h52 : Nonempty Unit := condition28
  have _h54 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic113 _ _ _ _ _ Shared01.fact42 Shared01.fact47 Shared03.fact63 Shared03.fact70 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h57 : Nonempty Unit := condition28
  have _h58 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic72 _ _ _ _ _ Shared01.fact42 Shared01.fact44 Shared03.fact64 Shared03.fact70 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h61 : Nonempty Unit := condition28
  have _h62 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic72 _ _ _ _ _ Shared01.fact42 Shared01.fact36 Shared03.fact50 Shared03.fact70 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact35 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h65 : Nonempty Unit := condition28
  have _h66 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic114 _ _ _ _ _ Shared01.fact42 Shared01.fact59 Shared03.fact75 Shared03.fact70 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact36 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h69 : Nonempty Unit := condition28
  have _h70 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic72 _ _ _ _ _ Shared01.fact42 Shared01.fact40 Shared03.fact53 Shared03.fact70 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h73 : Nonempty Unit := condition28
  have _h74 : Nontrivial TopologyByExample.RigidDendrite := condition29
  propLogic73 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact60 Shared03.fact56 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact39 : ¬(PreconnectedSpace (sp2)) :=
  have _h80 : Nonempty Unit := condition28
  have _h81 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic74 _ _ _ Shared03.fact77 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic55 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact37 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact43 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h89 : Nonempty Unit := condition28
  have _h90 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic115 _ _ _ _ Shared01.fact42 Shared03.fact70 Shared03.fact68 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic74 _ _ _ Shared03.fact73 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h95 : Nonempty Unit := condition28
  have _h96 : Nonempty TopologyByExample.RigidDendrite := condition31
  propLogic76 _ _ _ _ Shared01.fact42 Shared01.fact49 Shared03.fact70 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact44 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h101 : Nonempty Unit := condition28
  have _h102 : Nontrivial TopologyByExample.RigidDendrite := condition29
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact54 Shared03.fact61 Shared01.fact60 Shared03.fact56 Shared03.fact62 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic12 _ _ fact38 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact49 : T1Space (sp2) :=
  propLogic75 _ _ _ Shared01.fact58 Shared03.fact66 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : T2Space (sp2) :=
  propLogic75 _ _ _ Shared01.fact57 Shared03.fact52 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : CompactSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact39 Shared03.fact51 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact50 Shared03.fact72 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(DiscreteTopology (sp2)) :=
  propLogic74 _ _ _ Shared03.fact65 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : ¬(Finite (sp2)) :=
  propLogic74 _ _ _ Shared03.fact67 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : T0Space (sp2) :=
  propLogic75 _ _ _ Shared01.fact56 Shared03.fact74 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact56 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic26 _ _ _ Shared00.fact78 Shared00.fact70 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem fact57 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic0 _ _ _ Shared00.fact57 Shared00.fact58 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact58 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic9 _ _ fact57 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic9 _ _ fact56 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact60 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic9 _ _ Shared00.fact77 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact61 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic87 _ _ _ Shared00.fact66 Shared00.fact70 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty TopologyByExample.FourPointCrown := by
  have h133 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty TopologyByExample.SierpinskiCube := by
  have h135 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h135
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h134 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h136 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic97 _ _ _ Shared02.fact75 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact65 : Finite (sp0) :=
  propLogic53 _ _ _ Shared02.fact58 fact2 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact66 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact67 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic8 _ _ fact66 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h145 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h146 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic34 _ _ _ fact0 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact69 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact70 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact71 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic53 _ _ _ Shared02.fact76 fact8 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact72 : ¬(DiscreteTopology (sp0)) :=
  have _h156 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic60 _ _ Shared02.fact68 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic26 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact74 : T0Space (sp0) :=
  propLogic53 _ _ _ Shared02.fact72 fact7 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact75 : ¬(T1Space (sp0)) :=
  have _h163 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h164 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic54 _ _ _ Shared02.fact65 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact73 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic53 _ _ _ Shared02.fact69 fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact80 : PreconnectedSpace (sp0) :=
  propLogic53 _ _ _ Shared02.fact61 fact9 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic22 _ _ _ fact80 fact73 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (sp0)))
private theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h178 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h179 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic97 _ _ _ Shared02.fact70 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact84 : Countable (sp0) :=
  propLogic53 _ _ _ Shared02.fact62 fact22 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic87 _ _ _ fact84 fact72 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact86 : ¬(T2Space (sp0)) :=
  have _h189 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h190 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic54 _ _ _ Shared02.fact66 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact74 fact86 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact88 : CompactSpace (sp0) :=
  propLogic53 _ _ _ Shared02.fact59 fact26 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h196 : Nonempty TopologyByExample.FourPointCrown := condition62
  have _h197 : Nonempty TopologyByExample.SierpinskiCube := condition63
  propLogic54 _ _ _ Shared02.fact67 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic71 _ _ _ Shared02.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h202 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty Bool := by
  have h205 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h205
  have h204 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h205
    exact (inferInstance))
  exact h204
private theorem fact93 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h203 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h206 : Nonempty Bool := condition92
  propLogic91 _ _ _ _ _ fact9 Shared02.fact57 fact3 Shared02.fact41 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact94 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h209 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h210 : Nonempty Bool := condition92
  propLogic91 _ _ _ _ _ fact9 Shared02.fact57 fact4 Shared02.fact42 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic129 _ _ _ fact0 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact96 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h215 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h216 : Nonempty Bool := condition92
  propLogic91 _ _ _ _ _ fact9 Shared02.fact57 fact5 Shared02.fact56 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact97 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h219 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h220 : Nonempty Bool := condition92
  propLogic92 _ _ _ _ _ fact9 Shared02.fact57 fact6 Shared02.fact37 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h223 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h224 : Nonempty Bool := condition92
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ fact9 Shared02.fact57 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact99 : T0Space (sp1) :=
  propLogic75 _ _ _ fact7 Shared02.fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact100 : ¬(T1Space (sp1)) :=
  propLogic94 _ _ _ fact13 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic0 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact102 : ¬(PreconnectedSpace (sp1)) :=
  have _h234 : Nonempty TopologyByExample.SierpinskiCube := condition63
  have _h235 : Nonempty Bool := condition92
  propLogic69 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact103 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact24 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact104 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ fact103 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact102 fact104 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact106 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact98 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic28 _ _ _ fact18 Shared02.fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact108 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic94 _ _ _ fact20 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact109 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h249 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h250 : Nonempty Bool := condition92
  propLogic100 _ _ _ _ fact9 Shared02.fact57 fact16 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact108 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact111 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic96 _ _ _ _ _ _ _ fact111 Shared02.fact52 fact8 fact11 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact113 : ¬(T2Space (sp1)) :=
  propLogic94 _ _ _ fact24 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic0 _ _ _ fact99 fact113 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact115 : CompactSpace (sp1) :=
  propLogic75 _ _ _ fact26 Shared02.fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact116 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic94 _ _ _ fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact117 : ¬(DiscreteTopology (sp1)) :=
  propLogic94 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact118 : Finite (sp1) :=
  propLogic75 _ _ _ fact2 Shared02.fact34 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact1, fact3, fact4, fact0, fact5, fact6, fact12, fact14, fact15, fact17, fact18, fact20, fact16, fact21, fact23, fact25, fact13, fact24, fact26, fact9, fact27, fact11, fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact1) (dec_true fact3) (dec_true fact4) (dec_false fact0) (dec_true fact5) (dec_true fact6) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_false fact20) (dec_true fact16) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact13) (dec_false fact24) (dec_true fact26) (dec_true fact9) (dec_false fact27) (dec_false fact11) (dec_true fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, fact7, realises38⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact30, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact39, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact30) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact39) (dec_true fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact55, realises52⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨Shared00.fact55, Shared00.fact67, Shared00.fact68, Shared00.fact56, Shared00.fact75, Shared00.fact63, fact56, fact57, fact58, fact59, Shared00.fact71, Shared00.fact77, Shared00.fact74, fact60, fact61, Shared00.fact60, Shared00.fact58, Shared00.fact59, Shared00.fact62, Shared00.fact65, Shared00.fact69, Shared00.fact70, Shared00.fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true Shared00.fact55) (dec_true Shared00.fact67) (dec_true Shared00.fact68) (dec_true Shared00.fact56) (dec_true Shared00.fact75) (dec_true Shared00.fact63) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true Shared00.fact71) (dec_false Shared00.fact77) (dec_true Shared00.fact74) (dec_false fact60) (dec_false fact61) (dec_false Shared00.fact60) (dec_false Shared00.fact58) (dec_false Shared00.fact59) (dec_true Shared00.fact62) (dec_true Shared00.fact65) (dec_false Shared00.fact69) (dec_false Shared00.fact70) (dec_true Shared00.fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared00.fact57, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact64, fact66, fact67, fact68, fact69, fact70, fact73, fact76, fact77, fact78, fact79, fact81, fact82, fact83, fact85, fact87, fact75, fact86, fact88, fact80, fact89, fact72, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact64) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_false fact73) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact75) (dec_false fact86) (dec_true fact88) (dec_true fact80) (dec_false fact89) (dec_false fact72) (dec_true fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact74, realises63⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact101, fact105, fact106, fact107, fact108, fact109, fact110, fact112, fact114, fact100, fact113, fact115, fact102, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact90) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact101) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact100) (dec_false fact113) (dec_true fact115) (dec_false fact102) (dec_false fact116) (dec_false fact117) (dec_true fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact99, realises64⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
