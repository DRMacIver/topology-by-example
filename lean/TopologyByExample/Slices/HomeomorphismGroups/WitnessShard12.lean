/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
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
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Sphere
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp1 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic9 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact3 : CompactSpace (sp1) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp1) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp1) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp1) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact8 : ¬(Finite (sp1)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic21 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp1)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic5 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic12 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : TopologyByExample.CWComplexSpace (sp1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact14 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic32 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp1)))
private theorem fact15 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact16 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact17 : ¬(DiscreteTopology (sp1)) :=
  propLogic9 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp1)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic80 _ _ _ _ fact14 fact15 fact17 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (sp1)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp1)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact21 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact24 : T1Space (sp1) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp1)))
private theorem fact25 : TopologyByExample.PathPreconnectedSpace (sp1) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact26 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact27 : T0Space (sp1) :=
  propLogic32 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp1)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact29 : Finite Prop := inferInstance
private theorem fact30 : Finite (Prop × Prop) :=
  propLogic134 _ _ fact29 fact29 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact31 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact32 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact34 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop × Prop)))
private theorem fact36 : T0Space Prop := inferInstance
private theorem fact37 : TopologyByExample.ScatteredSpace Prop :=
  propLogic12 _ _ _ fact29 fact36 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
private theorem fact38 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic134 _ _ fact37 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact39 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem fact40 : ¬(T2Space Prop) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact41 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic9 _ _ fact40 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
private theorem fact42 : ¬(DiscreteTopology Prop) :=
  propLogic9 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty Prop := by
  have h51 : Nonempty Prop := inferInstance
  exact h51
private theorem fact44 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h52 : Nonempty Prop := condition43
  propLogic38 _ _ fact42 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic31 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact46 : T0Space (Prop × Prop) :=
  propLogic134 _ _ fact36 fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact47 : ¬(T1Space (Prop × Prop)) :=
  have _h59 : Nonempty Prop := condition43
  have _h60 : Nonempty Prop := condition43
  propLogic133 _ _ fact39 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic5 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic121 _ _ _ _ fact33 fact46 fact44 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
private theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic134 _ _ fact51 fact51 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem fact54 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem fact55 : PreconnectedSpace (Prop × Prop) :=
  propLogic134 _ _ fact54 fact54 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact56 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic15 _ _ _ fact55 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact57 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact58 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic121 _ _ _ _ fact33 fact46 fact44 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact59 : Countable Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact60 : Countable (Prop × Prop) :=
  propLogic134 _ _ fact59 fact59 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact61 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic106 _ _ _ fact60 fact44 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact62 : ¬(T2Space (Prop × Prop)) :=
  have _h87 : Nonempty Prop := condition43
  have _h88 : Nonempty Prop := condition43
  propLogic133 _ _ fact40 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic5 _ _ _ fact46 fact62 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop × Prop)))
private theorem fact64 : CompactSpace Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact65 : CompactSpace (Prop × Prop) :=
  propLogic134 _ _ fact64 fact64 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact66 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h96 : Nonempty Prop := condition43
  have _h97 : Nonempty Prop := condition43
  propLogic133 _ _ fact41 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact67 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact68 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact69 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact70 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact71 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic31 _ _ _ fact37 fact42 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic5 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact77 : ¬(R0Space Prop) :=
  propLogic33 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic19 _ _ _ fact71 fact77 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (Prop)))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic5 _ _ _ fact36 fact40 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
private theorem fact80 : ¬(Subsingleton Prop) :=
  have _h125 : Nonempty Prop := condition43
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
private theorem fact81 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic122 _ _ _ fact67 fact80 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic106 _ _ _ fact59 fact42 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.FourPointCrown := by
  have h133 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.SierpinskiCube := by
  have h135 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h135
private theorem fact86 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h134 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h136 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic52 _ _ _ Shared02.fact50 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact87 : Finite (sp0) :=
  propLogic76 _ _ _ Shared02.fact33 Shared00.fact65 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact88 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact89 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h145 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h146 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic54 _ _ _ Shared00.fact64 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact91 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact92 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact93 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic76 _ _ _ Shared02.fact51 Shared00.fact71 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact94 : ¬(DiscreteTopology (sp0)) :=
  have _h156 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic84 _ _ Shared02.fact43 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic31 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact96 : T0Space (sp0) :=
  propLogic76 _ _ _ Shared02.fact47 Shared00.fact70 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact97 : ¬(T1Space (sp0)) :=
  have _h163 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h164 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic63 _ _ _ Shared02.fact40 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact99 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact101 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic76 _ _ _ Shared02.fact44 Shared00.fact69 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact102 : PreconnectedSpace (sp0) :=
  propLogic76 _ _ _ Shared02.fact36 Shared00.fact67 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact103 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic15 _ _ _ fact102 fact95 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (sp0)))
private theorem fact104 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h178 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h179 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic52 _ _ _ Shared02.fact45 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact105 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact106 : Countable (sp0) :=
  propLogic76 _ _ _ Shared02.fact37 Shared00.fact68 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic106 _ _ _ fact106 fact94 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact108 : ¬(T2Space (sp0)) :=
  have _h189 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h190 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic63 _ _ _ Shared02.fact41 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ _ fact96 fact108 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact110 : CompactSpace (sp0) :=
  propLogic76 _ _ _ Shared02.fact34 Shared00.fact66 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h196 : Nonempty TopologyByExample.FourPointCrown := condition84
  have _h197 : Nonempty TopologyByExample.SierpinskiCube := condition85
  propLogic63 _ _ _ Shared02.fact42 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nontrivial Prop := by
  have h200 : Nontrivial Prop := inferInstance
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty Unit := by
  have h202 : Nonempty Unit := inferInstance
  exact h202
private theorem fact114 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h201 : Nontrivial Prop := condition112
  have _h203 : Nonempty Unit := condition113
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact54 Shared00.fact25 fact67 Shared00.fact0 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact115 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h206 : Nontrivial Prop := condition112
  have _h207 : Nonempty Unit := condition113
  propLogic118 _ _ _ _ _ fact54 Shared00.fact25 fact68 Shared00.fact12 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact116 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h210 : Nontrivial Prop := condition112
  have _h211 : Nonempty Unit := condition113
  propLogic118 _ _ _ _ _ fact54 Shared00.fact25 fact69 Shared00.fact9 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact117 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h214 : Nontrivial Prop := condition112
  have _h215 : Nonempty Unit := condition113
  propLogic85 _ _ _ _ _ fact54 Shared00.fact25 fact70 Shared00.fact1 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact118 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h218 : Nontrivial Prop := condition112
  have _h219 : Nonempty Unit := condition113
  propLogic118 _ _ _ _ _ fact54 Shared00.fact25 fact71 Shared00.fact24 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact119 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h222 : Nontrivial Prop := condition112
  have _h223 : Nonempty Unit := condition113
  propLogic85 _ _ _ _ _ fact54 Shared00.fact25 fact72 Shared00.fact5 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h226 : Nontrivial Prop := condition112
  have _h227 : Nonempty Unit := condition113
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ fact54 Shared00.fact25 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact121 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic55 _ _ _ fact36 Shared00.fact21 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact122 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact39 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic5 _ _ _ fact121 fact122 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact124 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h237 : Nonempty Prop := condition43
  have _h238 : Nonempty Unit := condition113
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact125 : ¬(TotallySeparatedSpace Prop) :=
  propLogic6 _ _ fact40 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact126 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact125 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact127 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic60 _ _ _ fact124 fact126 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact128 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact129 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic48 _ _ _ fact124 fact128 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact130 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic76 _ _ _ fact51 Shared00.fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact131 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact78 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact132 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h254 : Nontrivial Prop := condition112
  have _h255 : Nonempty Unit := condition113
  propLogic62 _ _ _ _ fact54 Shared00.fact25 fact81 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact133 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact134 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic119 _ _ _ _ _ _ _ fact134 Shared00.fact18 fact37 fact42 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact136 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact40 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact137 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic5 _ _ _ fact121 fact136 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := ((Prop) ⊕ (Unit))))
private theorem fact138 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic55 _ _ _ fact64 Shared00.fact4 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact139 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact41 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact140 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic55 _ _ _ fact29 Shared00.fact11 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
-- 00000111101101101111100: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.OpenOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (T1Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨fact0, fact2, fact9, fact10, fact1, fact11, fact7, fact6, fact12, fact18, fact19, fact21, fact22, fact20, fact15, fact23, fact24, fact5, fact3, fact26, fact4, fact17, fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  Core.mk_realises 2059744 (dec_false fact0) (dec_false fact2) (dec_false fact9) (dec_false fact10) (dec_false fact1) (dec_true fact11) (dec_true fact7) (dec_true fact6) (dec_true fact12) (dec_false fact18) (dec_true fact19) (dec_true fact21) (dec_false fact22) (dec_true fact20) (dec_true fact15) (dec_false fact23) (dec_true fact24) (dec_true fact5) (dec_true fact3) (dec_true fact26) (dec_true fact4) (dec_false fact17) (dec_false fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact27, realises25⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact28, fact31, fact32, fact33, fact34, fact35, fact45, fact48, fact49, fact50, fact52, fact56, fact57, fact58, fact61, fact63, fact47, fact62, fact65, fact55, fact66, fact44, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact28) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact52) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact61) (dec_false fact63) (dec_false fact47) (dec_false fact62) (dec_true fact65) (dec_true fact55) (dec_false fact66) (dec_false fact44) (dec_true fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact46, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact51, fact78, fact81, fact82, fact83, fact79, fact39, fact40, fact64, fact54, fact41, fact42, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact51) (dec_false fact78) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact79) (dec_false fact39) (dec_false fact40) (dec_true fact64) (dec_true fact54) (dec_false fact41) (dec_false fact42) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, fact36, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact86, fact88, fact89, fact90, fact91, fact92, fact95, fact98, fact99, fact100, fact101, fact103, fact104, fact105, fact107, fact109, fact97, fact108, fact110, fact102, fact111, fact94, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact86) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact97) (dec_false fact108) (dec_true fact110) (dec_true fact102) (dec_false fact111) (dec_false fact94) (dec_true fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact96, realises65⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact123, fact127, fact129, fact130, fact131, fact132, fact133, fact135, fact137, fact122, fact136, fact138, fact124, fact139, fact128, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_false fact123) (dec_false fact127) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact122) (dec_false fact136) (dec_true fact138) (dec_false fact124) (dec_false fact139) (dec_false fact128) (dec_true fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact121, realises69⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
