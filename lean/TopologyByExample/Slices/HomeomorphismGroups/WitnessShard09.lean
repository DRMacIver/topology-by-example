/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic91 _ _ fact1 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact3 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ fact4 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact6 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
private theorem fact7 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact6 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact8 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
private theorem fact9 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact8 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact10 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ fact3 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact11 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic91 _ _ fact0 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h18 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h18
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h19 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic80 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact14 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact15 : T0Space (sp0) :=
  propLogic92 _ _ fact14 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact16 : ¬(T1Space (sp0)) :=
  have _h25 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact17 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact20 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
private theorem fact21 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact23 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic92 _ _ fact22 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact24 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h39 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact25 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact26 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h46 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact28 : ¬(T2Space (sp0)) :=
  have _h50 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact29 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic1 _ _ _ fact15 fact28 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact30 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
private theorem fact31 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ fact30 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact32 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact33 : PreconnectedSpace (sp0) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact34 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact35 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h63 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact36 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact37 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact38 : ¬(Finite (sp0)) :=
  propLogic91 _ _ fact37 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic91 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact40 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic91 _ _ fact4 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic92 _ _ fact6 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic92 _ _ fact8 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic91 _ _ fact3 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact44 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic91 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h83 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic80 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact46 : T0Space (sp1) :=
  propLogic92 _ _ fact14 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact47 : ¬(T1Space (sp1)) :=
  have _h89 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact49 : ¬(DiscreteTopology (sp1)) :=
  have _h94 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact50 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic77 _ _ _ _ fact42 fact46 fact49 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic92 _ _ fact22 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h102 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact54 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact57 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic17 _ _ fact56 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h111 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic84 _ _ fact57 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact59 : ¬(T2Space (sp1)) :=
  have _h115 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ _ fact46 fact59 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact61 : CompactSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact62 : PreconnectedSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h123 : Nonempty TopologyByExample.RightOrderIntegers := condition12
  propLogic51 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact64 : ¬(Finite (sp1)) :=
  propLogic91 _ _ fact37 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic1 _ _ _ fact14 fact65 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact68 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact70 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic105 _ _ _ fact20 fact69 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic77 _ _ _ _ fact8 fact14 fact71 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic1 _ _ _ fact14 fact73 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact2, fact5, fact7, fact9, fact10, fact11, fact13, fact17, fact18, fact19, fact23, fact24, fact25, fact26, fact27, fact29, fact16, fact28, fact31, fact33, fact34, fact36, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact2) (dec_false fact5) (dec_true fact7) (dec_true fact9) (dec_false fact10) (dec_false fact11) (dec_false fact13) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_false fact16) (dec_false fact28) (dec_false fact31) (dec_true fact33) (dec_false fact34) (dec_false fact36) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact15, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact48, fact50, fact51, fact52, fact53, fact54, fact55, fact58, fact60, fact47, fact59, fact61, fact62, fact63, fact49, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact58) (dec_false fact60) (dec_false fact47) (dec_false fact59) (dec_true fact61) (dec_true fact62) (dec_false fact63) (dec_false fact49) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact46, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨fact1, fact4, fact6, fact8, fact3, fact0, fact21, fact66, fact67, fact20, fact22, fact68, fact70, fact72, fact56, fact74, fact65, fact73, fact30, fact75, fact76, fact71, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false fact1) (dec_false fact4) (dec_true fact6) (dec_true fact8) (dec_false fact3) (dec_false fact0) (dec_true fact21) (dec_false fact66) (dec_false fact67) (dec_true fact20) (dec_true fact22) (dec_true fact68) (dec_false fact70) (dec_false fact72) (dec_false fact56) (dec_false fact74) (dec_false fact65) (dec_false fact73) (dec_false fact30) (dec_true fact75) (dec_false fact76) (dec_false fact71) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, fact14, realises32⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
