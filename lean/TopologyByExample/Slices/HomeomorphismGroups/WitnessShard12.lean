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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev sp1 := TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact3 : CompactSpace (sp2) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp2) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp2) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact8 : ¬(Finite (sp2)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic1 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic14 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact14 : TopologyByExample.CWComplexSpace (sp2) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact15 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic20 _ _ _ fact14 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp2)))
private theorem fact16 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact17 : T0Space (sp2) :=
  propLogic20 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp2)))
private theorem fact18 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact19 : ¬(DiscreteTopology (sp2)) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp2)))
private theorem fact20 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic21 _ _ _ _ fact13 fact17 fact19 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp2)))
private theorem fact21 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp2)))
private theorem fact22 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact25 : T1Space (sp2) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp2)))
private theorem fact26 : TopologyByExample.PathPreconnectedSpace (sp2) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact27 : PreconnectedSpace (sp2) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp1)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp1)))
private theorem fact32 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp1)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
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
  propLogic51 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact54 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic53 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact43 : ¬(Finite (sp1)) :=
  propLogic27 _ _ _ Shared03.fact44 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic13 _ _ _ fact30 fact43 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp1)))
private theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact46 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact47 : SecondCountableTopology (sp1) :=
  propLogic28 _ _ _ Shared03.fact33 Shared00.fact40 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic105 _ _ _ fact47 fact34 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact50 : T1Space (sp1) :=
  propLogic28 _ _ _ Shared03.fact50 Shared00.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact51 : T2Space (sp1) :=
  propLogic28 _ _ _ Shared03.fact49 Shared00.fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : ¬(CompactSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic28 _ _ _ Shared03.fact46 Shared00.fact38 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : ¬(DiscreteTopology (sp1)) :=
  propLogic27 _ _ _ Shared03.fact43 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact55 : T0Space (sp1) :=
  propLogic28 _ _ _ Shared03.fact48 Shared00.fact43 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic91 _ _ fact29 («conditional_rule.closed-extension-rigid» (X := (sp1)))
private theorem fact57 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact30 («conditional_rule.closed-extension-finite-homeo» (X := (sp1)))
private theorem fact58 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := (sp1)))
private theorem fact59 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic91 _ _ fact28 («conditional_rule.closed-extension-abelian-homeo» (X := (sp1)))
private theorem fact60 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic92 _ _ fact32 («conditional_rule.closed-extension-torsion-homeo» (X := (sp1)))
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic92 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty (sp1) := by
  have h94 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h94
  have h93 : Nonempty (sp1) := inferInstance
  exact h93
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h95 : Nonempty (sp1) := condition62
  propLogic80 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact64 : T0Space (sp0) :=
  propLogic92 _ _ fact55 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact65 : ¬(T1Space (sp0)) :=
  have _h101 : Nonempty (sp1) := condition62
  propLogic51 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic91 _ _ fact44 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h111 : Nonempty (sp1) := condition62
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-hfpp» (X := (sp1)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact73 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h118 : Nonempty (sp1) := condition62
  propLogic51 _ («conditional_rule.closed-extension-not-cdh» (X := (sp1)))
private theorem fact74 : ¬(T2Space (sp0)) :=
  have _h122 : Nonempty (sp1) := condition62
  propLogic51 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic1 _ _ _ fact64 fact74 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact76 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact77 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-path-connected» (X := (sp1)))
private theorem fact78 : PreconnectedSpace (sp0) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact79 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h135 : Nonempty (sp1) := condition62
  propLogic51 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact81 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact82 : ¬(Finite (sp0)) :=
  propLogic91 _ _ fact43 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact84 : Finite (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact57 Shared02.fact57 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact87 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact88 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop × Prop)))
private theorem fact90 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact68 Shared02.fact68 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty Prop := by
  have h154 : Nonempty Prop := inferInstance
  exact h154
private theorem fact92 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h155 : Nonempty Prop := condition91
  propLogic47 _ _ Shared02.fact65 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact93 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic76 _ _ _ fact90 fact92 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact94 : T0Space (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact67 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact95 : ¬(T1Space (Prop × Prop)) :=
  have _h162 : Nonempty Prop := condition91
  have _h163 : Nonempty Prop := condition91
  propLogic12 _ _ Shared02.fact62 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic1 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact97 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic77 _ _ _ _ fact87 fact94 fact92 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact98 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact99 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact66 Shared02.fact66 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact100 : PreconnectedSpace (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact60 Shared02.fact60 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic16 _ _ _ fact100 fact93 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact102 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact103 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic77 _ _ _ _ fact87 fact94 fact92 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact104 : Countable (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact61 Shared02.fact61 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic78 _ _ _ fact104 fact92 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact106 : ¬(T2Space (Prop × Prop)) :=
  have _h184 : Nonempty Prop := condition91
  have _h185 : Nonempty Prop := condition91
  propLogic12 _ _ Shared02.fact63 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic1 _ _ _ fact94 fact106 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop × Prop)))
private theorem fact108 : CompactSpace (Prop × Prop) :=
  propLogic94 _ _ Shared02.fact58 Shared02.fact58 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact109 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h191 : Nonempty Prop := condition91
  have _h192 : Nonempty Prop := condition91
  propLogic12 _ _ Shared02.fact64 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
-- 00000111101101101111100: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.OpenOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (T1Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨fact0, fact2, fact9, fact10, fact1, fact11, fact7, fact6, fact12, fact20, fact21, fact22, fact23, fact13, fact16, fact24, fact25, fact5, fact3, fact27, fact4, fact19, fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  Core.mk_realises 2059744 (dec_false fact0) (dec_false fact2) (dec_false fact9) (dec_false fact10) (dec_false fact1) (dec_true fact11) (dec_true fact7) (dec_true fact6) (dec_true fact12) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_false fact23) (dec_true fact13) (dec_true fact16) (dec_false fact24) (dec_true fact25) (dec_true fact5) (dec_true fact3) (dec_true fact27) (dec_true fact4) (dec_false fact19) (dec_false fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact17, realises25⟩
-- 01101100000000001100100: three-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact29, fact30, fact31, fact28, fact32, fact33, fact35, fact36, fact41, fact42, fact44, fact34, fact45, fact46, fact48, fact49, fact50, fact51, fact52, fact39, fact53, fact54, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  Core.mk_realises 1245238 (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact28) (dec_true fact32) (dec_true fact33) (dec_false fact35) (dec_false fact36) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact34) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact39) (dec_true fact53) (dec_false fact54) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact55, realises33⟩
-- 01101100000010000001000: closed-extension(three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact63, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact75, fact65, fact74, fact76, fact78, fact79, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (528438 : Nat).testBit i.val) :=
  Core.mk_realises 528438 (dec_false fact56) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact65) (dec_false fact74) (dec_false fact76) (dec_true fact78) (dec_false fact79) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528438 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact64, realises35⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact83, fact85, fact86, fact87, fact88, fact89, fact93, fact96, fact97, fact98, fact99, fact101, fact102, fact103, fact105, fact107, fact95, fact106, fact108, fact100, fact109, fact92, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact83) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_false fact93) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact95) (dec_false fact106) (dec_true fact108) (dec_true fact100) (dec_false fact109) (dec_false fact92) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact94, realises46⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
