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
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SparseGapGrid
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
import TopologyByExample.Theorems.MediumCluster9MainClosures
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev sp1 := TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic10 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact3 : CompactSpace (sp2) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp2) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp2) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact8 : ¬(Finite (sp2)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic160 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic0 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic21 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic10 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic78 _ _ _ _ fact3 fact4 fact14 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (sp2)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp2)))
private theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact22 : T1Space (sp2) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp2)))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp2) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact24 : PreconnectedSpace (sp2) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact25 : TopologyByExample.CWComplexSpace (sp2) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact26 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic30 _ _ _ fact25 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp2)))
private theorem fact27 : T0Space (sp2) :=
  propLogic30 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp2)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp1)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp1)))
private theorem fact32 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic91 _ _ _ Shared00.fact34 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic10 _ _ fact34 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp1)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic10 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h45 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := by
  have h48 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h48
  have h47 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
  exact h47
private theorem fact39 : ¬(PreconnectedSpace (sp1)) :=
  have _h46 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  have _h49 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition38
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic91 _ _ _ Shared00.fact39 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact42 : ¬(DiscreteTopology (sp1)) :=
  propLogic91 _ _ _ Shared00.fact29 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic49 _ _ _ fact39 fact42 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact44 : ¬(Countable (sp1)) :=
  propLogic91 _ _ _ Shared00.fact25 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic13 _ _ _ fact31 fact44 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp1)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact48 : SecondCountableTopology (sp1) :=
  propLogic139 _ _ _ Shared01.fact101 Shared01.fact102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic15 _ _ _ fact48 fact34 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic10 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact51 : T1Space (sp1) :=
  propLogic139 _ _ _ Shared01.fact107 Shared01.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : T2Space (sp1) :=
  propLogic139 _ _ _ Shared01.fact106 Shared01.fact109 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(CompactSpace (sp1)) :=
  propLogic91 _ _ _ Shared00.fact20 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic139 _ _ _ Shared01.fact99 Shared01.fact100 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact55 : ¬(Finite (sp1)) :=
  propLogic91 _ _ _ Shared00.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : T0Space (sp1) :=
  propLogic139 _ _ _ Shared01.fact104 Shared01.fact105 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ fact29 («conditional_rule.closed-extension-rigid» (X := (sp1)))
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact30 («conditional_rule.closed-extension-finite-homeo» (X := (sp1)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := (sp1)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ fact28 («conditional_rule.closed-extension-abelian-homeo» (X := (sp1)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact32 («conditional_rule.closed-extension-torsion-homeo» (X := (sp1)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic4 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty (sp1) := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h96
  have h95 : Nonempty (sp1) := inferInstance
  exact h95
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h97 : Nonempty (sp1) := condition63
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact65 : T0Space (sp0) :=
  propLogic4 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact66 : ¬(T1Space (sp0)) :=
  have _h103 : Nonempty (sp1) := condition63
  propLogic56 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact67 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic108 _ _ fact45 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp1)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h113 : Nonempty (sp1) := condition63
  propLogic101 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-hfpp» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h120 : Nonempty (sp1) := condition63
  propLogic56 _ («conditional_rule.closed-extension-not-cdh» (X := (sp1)))
private theorem fact75 : ¬(T2Space (sp0)) :=
  have _h124 : Nonempty (sp1) := condition63
  propLogic56 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact65 fact75 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact77 : ¬(CompactSpace (sp0)) :=
  propLogic108 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-path-connected» (X := (sp1)))
private theorem fact79 : PreconnectedSpace (sp0) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic10 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h137 : Nonempty (sp1) := condition63
  propLogic56 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact82 : ¬(DiscreteTopology (sp0)) :=
  propLogic10 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact83 : ¬(Finite (sp0)) :=
  propLogic108 _ _ fact55 («conditional_rule.closed-extension-finite» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h145 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h145
private theorem fact85 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h146 : Nonempty TopologyByExample.ThreePointDiscrete := condition84
  propLogic5 _ _ Shared01.fact83 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact86 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact87 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact88 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ Shared01.fact83 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic13 _ _ _ Shared01.fact83 Shared01.fact80 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact90 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ Shared01.fact83 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact91 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact92 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic0 _ _ _ Shared01.fact83 Shared01.fact89 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact93 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact94 : Finite (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact98 Shared00.fact98 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact95 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact96 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact97 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact98 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact99 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact112 Shared00.fact112 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact100 : TopologyByExample.AnticompactSpace Prop :=
  propLogic5 _ _ Shared00.fact98 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Prop)))
private theorem fact101 : TopologyByExample.AnticompactSpace (Prop × Prop) :=
  propLogic144 _ _ fact100 fact100 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact102 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic28 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (Prop × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty Prop := by
  have h178 : Nonempty Prop := inferInstance
  exact h178
private theorem fact104 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h179 : Nonempty Prop := condition103
  propLogic1 _ _ Shared00.fact110 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic25 _ _ _ fact99 fact104 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact106 : T0Space (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact100 Shared00.fact100 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact107 : ¬(T1Space (Prop × Prop)) :=
  have _h186 : Nonempty Prop := condition103
  have _h187 : Nonempty Prop := condition103
  propLogic143 _ _ Shared00.fact101 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic0 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact109 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic107 _ _ _ _ fact97 fact106 fact104 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact111 Shared00.fact111 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact112 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic9 _ _ _ fact99 fact104 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact113 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact114 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic107 _ _ _ _ fact97 fact106 fact104 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact115 : Countable (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact107 Shared00.fact107 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact116 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic77 _ _ _ fact115 fact104 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact117 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h206 : Nonempty Prop := condition103
  have _h207 : Nonempty Prop := condition103
  propLogic143 _ _ Shared00.fact104 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact118 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic10 _ _ fact117 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact119 : ¬(T2Space (Prop × Prop)) :=
  have _h211 : Nonempty Prop := condition103
  have _h212 : Nonempty Prop := condition103
  propLogic143 _ _ Shared00.fact108 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact120 : CompactSpace (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact99 Shared00.fact99 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact121 : PreconnectedSpace (Prop × Prop) :=
  propLogic144 _ _ Shared00.fact106 Shared00.fact106 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact122 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h219 : Nonempty Prop := condition103
  have _h220 : Nonempty Prop := condition103
  propLogic143 _ _ Shared00.fact109 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact123 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h224 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h223 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := propLogic10 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact123 h224
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h225 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h222 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact124 h225
  exact h222
private theorem fact126 : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
private theorem fact127 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.homogeneous
private theorem fact128 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h228 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h227 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact127 fact128 h228
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := by
  have h229 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h226 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := propLogic21 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact126 fact129 h229
  exact h226
private theorem fact131 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.compactOpen
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h231 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h230 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic17 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact128 fact123 h231
  exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h233 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h232 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact132 h233
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h235 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h234 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact127 h235
  exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h237 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h236 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact127 h237
  exact h236
private theorem fact136 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_biconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h240 : (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h239 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) fact136 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h241 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h238 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := propLogic15 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact129 fact137 h241
  exact h238
private theorem fact139 : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := by
  have h244 : (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h243 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := propLogic5 (T0Space TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact139 h244
  exact h243
private theorem fact141 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_weaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h246 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h245 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogic10 (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact141 h246
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h247 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : T0Space TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h242 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic107 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact128 fact140 fact142 h247
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h249 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h248 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic77 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) fact126 fact142 h249
  exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h251 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := propLogic10 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact132 h251
  exact h250
private theorem fact146 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h254 : (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h253 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) fact146 h254
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h255 : (T2Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T2Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h252 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) fact147 h255
  exact h252
private theorem fact149 : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_compact
private theorem fact150 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h258 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h257 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic3 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact150 h258
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h259 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h256 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic5 (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact151 h259
  exact h256
private theorem fact153 : ¬(FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h261 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h260 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) fact153 h261
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h263 : (Finite TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h262 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := propLogic7 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact149 h263
  exact h262
-- 00000111101101101111100: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.OpenOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (T1Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨fact0, fact2, fact9, fact10, fact1, fact11, fact7, fact6, fact12, fact15, fact16, fact18, fact19, fact17, fact20, fact21, fact22, fact5, fact3, fact24, fact4, fact14, fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  Core.mk_realises 2059744 (dec_false fact0) (dec_false fact2) (dec_false fact9) (dec_false fact10) (dec_false fact1) (dec_true fact11) (dec_true fact7) (dec_true fact6) (dec_true fact12) (dec_false fact15) (dec_true fact16) (dec_true fact18) (dec_false fact19) (dec_true fact17) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact5) (dec_true fact3) (dec_true fact24) (dec_true fact4) (dec_false fact14) (dec_false fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact27, realises25⟩
-- 01101100000000001100100: three-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact29, fact30, fact31, fact28, fact32, fact33, fact35, fact36, fact41, fact43, fact45, fact34, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact39, fact54, fact42, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  Core.mk_realises 1245238 (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact28) (dec_true fact32) (dec_true fact33) (dec_false fact35) (dec_false fact36) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact34) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_false fact39) (dec_true fact54) (dec_false fact42) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact56, realises33⟩
-- 01101100000010000001000: closed-extension(three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact64, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact76, fact66, fact75, fact77, fact79, fact80, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (528438 : Nat).testBit i.val) :=
  Core.mk_realises 528438 (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact66) (dec_false fact75) (dec_false fact77) (dec_true fact79) (dec_false fact80) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528438 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact65, realises35⟩
-- 01101111101101111110111: three-point-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨Shared01.fact92, Shared01.fact86, Shared01.fact87, Shared01.fact80, Shared01.fact97, Shared01.fact84, fact87, fact86, fact88, fact89, Shared01.fact88, fact91, Shared01.fact90, fact90, Shared01.fact85, fact85, Shared01.fact96, Shared01.fact95, Shared01.fact82, fact92, Shared01.fact91, Shared01.fact83, Shared01.fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false Shared01.fact92) (dec_true Shared01.fact86) (dec_true Shared01.fact87) (dec_false Shared01.fact80) (dec_true Shared01.fact97) (dec_true Shared01.fact84) (dec_true fact87) (dec_true fact86) (dec_true fact88) (dec_false fact89) (dec_true Shared01.fact88) (dec_true fact91) (dec_false Shared01.fact90) (dec_true fact90) (dec_true Shared01.fact85) (dec_true fact85) (dec_true Shared01.fact96) (dec_true Shared01.fact95) (dec_true Shared01.fact82) (dec_false fact92) (dec_true Shared01.fact91) (dec_true Shared01.fact83) (dec_true Shared01.fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, Shared01.fact94, realises39⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact93, fact95, fact96, fact97, fact98, fact102, fact105, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact116, fact118, fact107, fact119, fact120, fact121, fact122, fact104, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact93) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_true fact102) (dec_false fact105) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact107) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact104) (dec_true fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact106, realises46⟩
-- 00110110011100001001000: sparse-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (T1Space TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(Finite TopologyByExample.Spaces.SparseGapGrid.X)) := ⟨fact125, fact124, fact130, fact128, fact123, fact131, fact127, fact132, fact133, fact129, fact134, fact135, fact138, fact143, fact144, fact145, fact139, fact148, fact149, fact152, fact154, fact142, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.Spaces.SparseGapGrid.X) = (fun i ↦ (593516 : Nat).testBit i.val) :=
  Core.mk_realises 593516 (dec_false fact125) (dec_false fact124) (dec_true fact130) (dec_true fact128) (dec_false fact123) (dec_true fact131) (dec_true fact127) (dec_false fact132) (dec_false fact133) (dec_true fact129) (dec_true fact134) (dec_true fact135) (dec_false fact138) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact139) (dec_false fact148) (dec_false fact149) (dec_true fact152) (dec_false fact154) (dec_false fact142) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593516 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact140, realises84⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
