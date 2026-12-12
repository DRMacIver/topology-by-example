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
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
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
import TopologyByExample.Theorems.CountableEndomorphisms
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
import TopologyByExample.Theorems.MultipleLimits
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev sp3 := TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)
private noncomputable abbrev sp5 := (TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)
private noncomputable abbrev sp6 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev sp7 := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp6)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp6)))
private theorem fact3 : CompactSpace (sp6) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp6) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp6) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp6)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp6) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp6) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact8 : ¬(Finite (sp6)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic227 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp6)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic13 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp6)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic9 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp6)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact14 : ¬(DiscreteTopology (sp6)) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp6)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic6 _ _ _ _ fact3 fact4 fact14 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (sp6)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp6)))
private theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact22 : T1Space (sp6) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp6)))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp6) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact24 : PreconnectedSpace (sp6) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact25 : TopologyByExample.CWComplexSpace (sp6) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact26 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic19 _ _ _ fact25 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp6)))
private theorem fact27 : T0Space (sp6) :=
  propLogic19 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp6)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp3)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp3)))
private theorem fact32 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp3)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact202 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp3)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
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
private theorem fact39 : ¬(PreconnectedSpace (sp3)) :=
  have _h46 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  have _h49 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := condition38
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact208 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic90 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact42 : ¬(DiscreteTopology (sp3)) :=
  propLogic71 _ _ _ Shared03.fact197 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic91 _ _ _ fact39 fact42 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact44 : ¬(Countable (sp3)) :=
  propLogic71 _ _ _ Shared03.fact186 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic46 _ _ _ fact31 fact44 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact203 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : SecondCountableTopology (sp3) :=
  propLogic184 _ _ _ Shared03.fact187 Shared00.fact279 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic40 _ _ _ fact48 fact34 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact51 : T1Space (sp3) :=
  propLogic184 _ _ _ Shared03.fact184 Shared00.fact285 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : T2Space (sp3) :=
  propLogic184 _ _ _ Shared03.fact179 Shared00.fact286 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(CompactSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic184 _ _ _ Shared03.fact201 Shared00.fact277 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact55 : ¬(Finite (sp3)) :=
  propLogic71 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : T0Space (sp3) :=
  propLogic184 _ _ _ Shared03.fact204 Shared00.fact282 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic43 _ _ fact29 («conditional_rule.closed-extension-rigid» (X := (sp3)))
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic26 _ _ fact30 («conditional_rule.closed-extension-finite-homeo» (X := (sp3)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic26 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic43 _ _ fact28 («conditional_rule.closed-extension-abelian-homeo» (X := (sp3)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic26 _ _ fact32 («conditional_rule.closed-extension-torsion-homeo» (X := (sp3)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic26 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty (sp3) := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h96
  have h95 : Nonempty (sp3) := inferInstance
  exact h95
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h97 : Nonempty (sp3) := condition63
  propLogic154 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact65 : T0Space (sp1) :=
  propLogic26 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp3)))
private theorem fact66 : ¬(T1Space (sp1)) :=
  have _h103 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (sp3)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic43 _ _ fact45 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp3)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h113 : Nonempty (sp3) := condition63
  propLogic155 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic42 _ («conditional_rule.closed-extension-hfpp» (X := (sp3)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h120 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (sp3)))
private theorem fact75 : ¬(T2Space (sp1)) :=
  have _h124 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (sp3)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ _ fact65 fact75 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact77 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp3)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (sp3)))
private theorem fact79 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h137 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact82 : ¬(DiscreteTopology (sp1)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact83 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact55 («conditional_rule.closed-extension-finite» (X := (sp3)))
private theorem fact84 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared02.fact284 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h146 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h146
private theorem fact86 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h147 : Nonempty TopologyByExample.ThreePointDiscrete := condition85
  propLogic1 _ _ Shared02.fact278 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact87 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact88 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared02.fact278 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic46 _ _ _ Shared02.fact278 Shared02.fact275 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact90 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared02.fact278 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact91 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact92 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ Shared02.fact278 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact93 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic13 _ _ _ Shared02.fact278 Shared02.fact285 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact94 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact95 : Finite (Prop × Prop) :=
  propLogic206 _ _ Shared01.fact303 Shared01.fact303 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact96 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact97 : TopologyByExample.CountableEndomorphisms (Prop × Prop) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Prop × Prop)))
private theorem fact98 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact99 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact100 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact101 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic206 _ _ Shared01.fact309 Shared01.fact309 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact102 : TopologyByExample.AnticompactSpace Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Prop)))
private theorem fact103 : TopologyByExample.AnticompactSpace (Prop × Prop) :=
  propLogic206 _ _ fact102 fact102 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact104 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic7 _ _ _ fact101 fact103 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (Prop × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty Prop := by
  have h182 : Nonempty Prop := inferInstance
  exact h182
private theorem fact106 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h183 : Nonempty Prop := condition105
  propLogic24 _ _ Shared01.fact302 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic17 _ _ _ fact101 fact106 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact108 : T0Space (Prop × Prop) :=
  propLogic206 _ _ Shared01.fact295 Shared01.fact295 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact109 : ¬(T1Space (Prop × Prop)) :=
  have _h190 : Nonempty Prop := condition105
  have _h191 : Nonempty Prop := condition105
  propLogic205 _ _ Shared01.fact296 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic13 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic80 _ _ _ _ fact99 fact108 fact106 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact112 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact113 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic206 _ _ Shared01.fact304 Shared01.fact304 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact114 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic10 _ _ _ fact101 fact106 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact115 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic80 _ _ _ _ fact99 fact108 fact106 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact117 : Countable Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact118 : Countable (Prop × Prop) :=
  propLogic206 _ _ fact117 fact117 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic30 _ _ _ fact118 fact106 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact120 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h212 : Nonempty Prop := condition105
  have _h213 : Nonempty Prop := condition105
  propLogic205 _ _ Shared01.fact299 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact122 : ¬(T2Space (Prop × Prop)) :=
  have _h217 : Nonempty Prop := condition105
  have _h218 : Nonempty Prop := condition105
  propLogic205 _ _ Shared01.fact305 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact123 : CompactSpace Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact124 : CompactSpace (Prop × Prop) :=
  propLogic206 _ _ fact123 fact123 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact125 : PreconnectedSpace (Prop × Prop) :=
  propLogic206 _ _ Shared01.fact301 Shared01.fact301 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h227 : Nonempty Prop := condition105
  have _h228 : Nonempty Prop := condition105
  propLogic205 _ _ Shared01.fact306 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact127 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic0 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact128 : TopologyByExample.CountableEndomorphisms Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Prop)))
private theorem fact129 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Prop)))
private theorem fact130 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic1 _ _ Shared01.fact308 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact131 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact132 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic17 _ _ _ Shared01.fact309 Shared01.fact302 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem fact134 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic13 _ _ _ Shared01.fact295 Shared01.fact296 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact135 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact136 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact137 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic0 _ _ Shared01.fact294 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (Prop)))
private theorem fact138 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic30 _ _ _ fact117 Shared01.fact302 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic13 _ _ _ Shared01.fact295 Shared01.fact305 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.FourPointCrown := by
  have h257 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty TopologyByExample.SierpinskiCube := by
  have h259 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h259
private theorem fact142 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h258 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h260 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic93 _ _ _ Shared03.fact146 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact143 : Finite (sp5) :=
  propLogic14 _ _ _ Shared03.fact126 Shared00.fact249 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact144 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp5)))
private theorem fact145 : TopologyByExample.CountableEndomorphisms (sp5) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (sp5)))
private theorem fact146 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (sp5)))
private theorem fact147 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h271 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h272 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic81 _ _ _ Shared00.fact248 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact148 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp5)))
private theorem fact149 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic14 _ _ _ Shared03.fact147 Shared00.fact270 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact150 : TopologyByExample.AnticompactSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ Shared03.fact126 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact151 : TopologyByExample.AnticompactSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact249 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact152 : TopologyByExample.AnticompactSpace (sp5) :=
  propLogic14 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact153 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic7 _ _ _ fact149 fact152 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact154 : ¬(DiscreteTopology (sp5)) :=
  have _h288 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic41 _ _ Shared03.fact139 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact155 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic17 _ _ _ fact149 fact154 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact156 : T0Space (sp5) :=
  propLogic14 _ _ _ Shared03.fact129 Shared00.fact252 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact157 : ¬(T1Space (sp5)) :=
  have _h295 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h296 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic89 _ _ _ Shared03.fact130 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact159 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact160 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact161 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic14 _ _ _ Shared03.fact141 Shared00.fact265 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact162 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic10 _ _ _ fact149 fact154 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact163 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h308 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h309 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic93 _ _ _ Shared03.fact142 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact164 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact165 : Countable (sp5) :=
  propLogic14 _ _ _ Shared03.fact135 Shared00.fact258 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact166 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic30 _ _ _ fact165 fact154 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp5)) (h2 := h2))
private theorem fact167 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h319 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h320 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic89 _ _ _ Shared03.fact133 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact168 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact169 : ¬(T2Space (sp5)) :=
  have _h324 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h325 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic89 _ _ _ Shared03.fact143 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact170 : CompactSpace (sp5) :=
  propLogic14 _ _ _ Shared03.fact127 Shared00.fact250 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact171 : PreconnectedSpace (sp5) :=
  propLogic14 _ _ _ Shared03.fact134 Shared00.fact257 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact172 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h332 : Nonempty TopologyByExample.FourPointCrown := condition140
  have _h333 : Nonempty TopologyByExample.SierpinskiCube := condition141
  propLogic89 _ _ _ Shared03.fact144 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic107 _ _ _ Shared03.fact122 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h338 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition175 : Nonempty Bool := by
  have h341 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h341
  have h340 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h341
    exact (inferInstance))
  exact h340
private theorem fact176 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h339 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h342 : Nonempty Bool := condition175
  propLogic174 _ _ _ _ _ Shared00.fact257 Shared03.fact49 Shared00.fact264 Shared03.fact118 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact177 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h345 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h346 : Nonempty Bool := condition175
  propLogic174 _ _ _ _ _ Shared00.fact257 Shared03.fact49 Shared00.fact263 Shared03.fact117 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic99 _ _ _ Shared00.fact248 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact179 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h351 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h352 : Nonempty Bool := condition175
  propLogic174 _ _ _ _ _ Shared00.fact257 Shared03.fact49 Shared00.fact273 Shared03.fact124 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact180 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h355 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h356 : Nonempty Bool := condition175
  propLogic108 _ _ _ _ _ Shared00.fact257 Shared03.fact49 Shared00.fact251 Shared03.fact115 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h359 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h360 : Nonempty Bool := condition175
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact257 Shared03.fact49 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact182 : T0Space (sp7) :=
  propLogic102 _ _ _ Shared00.fact252 Shared03.fact3 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact183 : ¬(T1Space (sp7)) :=
  propLogic101 _ _ _ Shared00.fact253 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact184 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact185 : ¬(PreconnectedSpace (sp7)) :=
  have _h370 : Nonempty TopologyByExample.SierpinskiCube := condition141
  have _h371 : Nonempty Bool := condition175
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact186 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic101 _ _ _ Shared00.fact274 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact187 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact185 fact186 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact188 : ¬(DiscreteTopology (sp7)) :=
  propLogic101 _ _ _ Shared00.fact260 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic91 _ _ _ fact185 fact188 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact190 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic47 _ _ _ Shared00.fact265 Shared03.fact119 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact191 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic101 _ _ _ Shared00.fact269 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact192 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h385 : Nontrivial TopologyByExample.SierpinskiCube := condition174
  have _h386 : Nonempty Bool := condition175
  propLogic92 _ _ _ _ Shared00.fact257 Shared03.fact49 Shared00.fact266 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic101 _ _ _ Shared00.fact272 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic175 _ _ _ _ _ _ _ Shared00.fact271 Shared03.fact40 Shared00.fact270 Shared00.fact260 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact195 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic101 _ _ _ Shared00.fact256 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact197 : ¬(T2Space (sp7)) :=
  propLogic101 _ _ _ Shared00.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact198 : CompactSpace (sp7) :=
  propLogic102 _ _ _ Shared00.fact250 Shared03.fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact199 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic101 _ _ _ Shared00.fact268 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact200 : Finite (sp7) :=
  propLogic102 _ _ _ Shared00.fact249 Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nontrivial Prop := by
  have h405 : Nontrivial Prop := inferInstance
  exact h405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty Unit := by
  have h407 : Nonempty Unit := inferInstance
  exact h407
private theorem fact203 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h406 : Nontrivial Prop := condition201
  have _h408 : Nonempty Unit := condition202
  propLogic228 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact301 Shared01.fact217 Shared01.fact308 Shared01.fact191 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact204 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h411 : Nontrivial Prop := condition201
  have _h412 : Nonempty Unit := condition202
  propLogic178 _ _ _ _ _ Shared01.fact301 Shared01.fact217 fact127 Shared01.fact203 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact205 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h415 : Nontrivial Prop := condition201
  have _h416 : Nonempty Unit := condition202
  propLogic178 _ _ _ _ _ Shared01.fact301 Shared01.fact217 fact129 Shared01.fact200 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact206 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h419 : Nontrivial Prop := condition201
  have _h420 : Nonempty Unit := condition202
  propLogic82 _ _ _ _ _ Shared01.fact301 Shared01.fact217 fact130 Shared01.fact192 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact207 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h423 : Nontrivial Prop := condition201
  have _h424 : Nonempty Unit := condition202
  propLogic178 _ _ _ _ _ Shared01.fact301 Shared01.fact217 fact131 Shared01.fact216 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact208 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h427 : Nontrivial Prop := condition201
  have _h428 : Nonempty Unit := condition202
  propLogic82 _ _ _ _ _ Shared01.fact301 Shared01.fact217 fact132 Shared01.fact196 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h431 : Nontrivial Prop := condition201
  have _h432 : Nonempty Unit := condition202
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact301 Shared01.fact217 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact210 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic85 _ _ _ Shared01.fact295 Shared01.fact213 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact211 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact296 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic13 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact213 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h442 : Nonempty Prop := condition105
  have _h443 : Nonempty Unit := condition202
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact214 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact312 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact215 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic90 _ _ _ fact213 fact214 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact216 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact302 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact217 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ fact213 fact216 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact218 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic14 _ _ _ Shared01.fact304 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact219 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact307 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact220 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h457 : Nontrivial Prop := condition201
  have _h458 : Nonempty Unit := condition202
  propLogic92 _ _ _ _ Shared01.fact301 Shared01.fact217 fact137 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact221 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact311 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Prop)) (Y := (Unit)))
private theorem fact222 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic143 _ _ _ _ _ _ _ Shared01.fact310 Shared01.fact210 Shared01.fact309 Shared01.fact302 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact223 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact299 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact225 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact305 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact226 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic85 _ _ _ fact123 Shared01.fact195 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact227 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic89 _ _ _ Shared01.fact306 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact228 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic85 _ _ _ Shared01.fact303 Shared01.fact202 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
private theorem fact229 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h478 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h477 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact229 h478
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h479 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h476 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact230 h479
  exact h476
private theorem fact232 : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
private theorem fact233 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.homogeneous
private theorem fact234 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h482 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h481 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic19 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact233 fact234 h482
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := by
  have h483 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h480 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := propLogic9 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact232 fact235 h483
  exact h480
private theorem fact237 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.compactOpen
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h485 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h484 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact234 fact229 h485
  exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h487 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h486 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact238 h487
  exact h486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h489 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h488 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact233 h489
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h491 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h490 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact233 h491
  exact h490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h494 : (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h493 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact229 h494
  exact h493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h495 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h492 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact235 fact242 h495
  exact h492
private theorem fact244 : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := by
  have h498 : (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h497 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := propLogic1 (T0Space TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact244 h498
  exact h497
private theorem fact246 : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h501 : (Finite TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h500 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact246 h501
  exact h500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h502 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h499 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact234 fact247 h502
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h503 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : T0Space TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h496 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact234 fact245 fact248 h503
  exact h496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h505 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h504 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic30 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) fact232 fact248 h505
  exact h504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h507 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h506 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact238 h507
  exact h506
private theorem fact252 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.MultipleLimits.grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h510 : (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h509 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact252 h510
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h511 : (T2Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T2Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h508 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) fact253 h511
  exact h508
private theorem fact255 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h514 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h513 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact255 h514
  exact h513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h515 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h512 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic1 (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact256 h515
  exact h512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h518 : (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h517 : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic23 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact255 fact246 h518
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h519 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h516 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact258 h519
  exact h516
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ _ Shared00.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact261 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact262 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact263 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact129 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact264 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact265 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic229 _ _ Shared03.fact199 Shared03.fact199 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact266 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic230 _ _ _ Shared03.fact199 fact265 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h536 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h536
  have h537 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h536
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h537
  have h535 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h536
    let h_infinite := h537
    exact (inferInstance))
  exact h535
private theorem fact268 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h538 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition267
  have _h539 : Nonempty (sp3) := condition63
  propLogic118 _ _ _ _ _ Shared00.fact127 Shared00.fact134 fact33 fact266 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact269 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic71 _ _ _ Shared03.fact207 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact270 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h544 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition267
  have _h545 : Nonempty (sp3) := condition63
  propLogic219 _ _ _ _ _ Shared00.fact156 fact269 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact271 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact272 : ¬(PreconnectedSpace (sp0)) :=
  have _h551 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition267
  have _h552 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact273 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact274 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact272 fact273 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact275 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact276 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ fact272 fact275 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact277 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h562 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition267
  have _h563 : Nonempty (sp3) := condition63
  propLogic125 _ _ _ _ Shared00.fact127 fact266 fact45 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact278 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ fact34 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact279 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic97 _ _ _ Shared00.fact142 fact46 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact280 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic83 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact281 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact282 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic53 _ _ fact281 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact283 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact284 : T1Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact152 fact51 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact285 : T2Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact151 fact52 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact286 : ¬(CompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact287 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic85 _ _ _ Shared00.fact144 fact54 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact288 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ Shared00.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact289 : T0Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact150 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h590 : ((TopologyByExample.RigidSpace (sp4)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp4)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h589 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic43 (TopologyByExample.RigidSpace (sp4)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact231 h590
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h592 : ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp4)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h591 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact230 h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h594 : ((TopologyByExample.CountableHomeomorphismGroup (sp4)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp4)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h593 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic26 (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact236 h594
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h596 : ((TopologyByExample.AbelianHomeomorphismGroup (sp4)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp4)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h595 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic26 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact234 h596
  exact h595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
  have h598 : ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp4)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h597 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := propLogic43 (TopologyByExample.TorsionHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact229 h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.CompactOpenHomeoGroup (sp4) := by
  have h600 : ((TopologyByExample.CompactOpenHomeoGroup (sp4)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp4)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h599 : TopologyByExample.CompactOpenHomeoGroup (sp4) := propLogic26 (TopologyByExample.CompactOpenHomeoGroup (sp4)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) fact237 h600
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : Countable (sp4) := by
  have h604 : ((Countable (sp4)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp4)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X))
  have h603 : Countable (sp4) := propLogic26 (Countable (sp4)) (Countable TopologyByExample.Spaces.SparseGapGrid.X) fact232 h604
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : BaireSpace (sp4) := by
  have h606 : (((BaireSpace (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp4))))
  have h605 : BaireSpace (sp4) := propLogic42 (BaireSpace (sp4)) h606
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h609 : (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h608 : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := propLogic3 (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact244 fact248 h609
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(AlexandrovDiscrete (sp4)) := by
  have h610 : (((AlexandrovDiscrete (sp4)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp4)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X)))
  have h607 : ¬(AlexandrovDiscrete (sp4)) := propLogic41 (AlexandrovDiscrete (sp4)) (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) fact298 h610
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) := by
  have h611 : (Countable (sp4)) → (BaireSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) → (AlexandrovDiscrete (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : Countable (sp4) := h1
    let : BaireSpace (sp4) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp4) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp4))
  have h602 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) := propLogic179 (AlexandrovDiscrete (sp4)) (BaireSpace (sp4)) (Countable (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact296 fact297 fact299 h611
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := by
  have h612 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h601 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact300 h612
  exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h614 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h613 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact293 fact294 h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h616 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h615 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) fact302 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := by
  have h619 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp4))))
  have h618 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : 3 ≤ Cardinal.mk (sp4) := by
  have h622 : (((Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) ∨ (3 ≤ Cardinal.mk (sp4))) ∧ ((4 ≤ Cardinal.mk (sp4)) → (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X)) ∧ ((3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) → (4 ≤ Cardinal.mk (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) ∨ (3 ≤ Cardinal.mk (sp4))) ∧ ((4 ≤ Cardinal.mk (sp4)) → (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X)) ∧ ((3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) → (4 ≤ Cardinal.mk (sp4))))
  have h621 : 3 ≤ Cardinal.mk (sp4) := propLogic180 (4 ≤ Cardinal.mk (sp4)) (3 ≤ Cardinal.mk (sp4)) (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) fact242 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(Subsingleton (sp4)) := by
  have h623 : (3 ≤ Cardinal.mk (sp4)) → (¬(Subsingleton (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (sp4)))
  have h620 : ¬(Subsingleton (sp4)) := propLogic11 (3 ≤ Cardinal.mk (sp4)) (Subsingleton (sp4)) fact305 h623
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := by
  have h624 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h617 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact304 fact306 h624
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h626 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp4)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h625 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact240 h626
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h628 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h627 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) fact300 h628
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h633 : (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h632 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic231 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact244 fact234 fact247 h633
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp4)) := by
  have h634 : ((TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h631 : ¬(TopologyByExample.ScatteredSpace (sp4)) := propLogic43 (TopologyByExample.ScatteredSpace (sp4)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) fact310 h634
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(DiscreteTopology (sp4)) := by
  have h635 : (DiscreteTopology (sp4)) → (TopologyByExample.ScatteredSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : DiscreteTopology (sp4) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp4))
  have h630 : ¬(DiscreteTopology (sp4)) := propLogic2 (DiscreteTopology (sp4)) (TopologyByExample.ScatteredSpace (sp4)) fact311 h635
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h636 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h629 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic30 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact296 fact312 h636
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : T0Space (sp4) := by
  have h639 : ((T0Space (sp4)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp4)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X))
  have h638 : T0Space (sp4) := propLogic26 (T0Space (sp4)) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact245 h639
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h643 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h642 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic39 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact255 fact244 fact242 h643
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.SoberSpace (sp4)) := by
  have h644 : ((TopologyByExample.SoberSpace (sp4)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp4)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h641 : ¬(TopologyByExample.SoberSpace (sp4)) := propLogic43 (TopologyByExample.SoberSpace (sp4)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) fact315 h644
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(T2Space (sp4)) := by
  have h645 : (T2Space (sp4)) → (TopologyByExample.SoberSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp4))
  have h640 : ¬(T2Space (sp4)) := propLogic4 (TopologyByExample.SoberSpace (sp4)) (T2Space (sp4)) fact316 h645
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h646 : (T0Space (sp4)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (T2Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : T0Space (sp4) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp4))
  have h637 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (T0Space (sp4)) (T2Space (sp4)) fact314 fact317 h646
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Finite (sp4)) := by
  have h649 : ((Finite (sp4)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp4)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X))
  have h648 : ¬(Finite (sp4)) := propLogic43 (Finite (sp4)) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact247 h649
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(T1Space (sp4)) := by
  have h650 : (Countable (sp4)) → (BaireSpace (sp4)) → (T1Space (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3 h4
    let : Countable (sp4) := h1
    let : BaireSpace (sp4) := h2
    let : T1Space (sp4) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp4))
  have h647 : ¬(T1Space (sp4)) := propLogic181 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (BaireSpace (sp4)) (Countable (sp4)) (Finite (sp4)) (T1Space (sp4)) fact296 fact297 fact293 fact319 h650
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(CompactSpace (sp4)) := by
  have h652 : ((CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h651 : ¬(CompactSpace (sp4)) := propLogic43 (CompactSpace (sp4)) (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact246 h652
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : TopologyByExample.PathPreconnectedSpace (sp4) := by
  have h655 : (((TopologyByExample.PathPreconnectedSpace (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp4))))
  have h654 : TopologyByExample.PathPreconnectedSpace (sp4) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp4)) h655
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : PreconnectedSpace (sp4) := by
  have h656 : (TopologyByExample.PathPreconnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp4) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h653 : PreconnectedSpace (sp4) := propLogic1 (PreconnectedSpace (sp4)) (TopologyByExample.PathPreconnectedSpace (sp4)) fact322 h656
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h658 : (TopologicalSpace.MetrizableSpace (sp4)) → (T2Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp4))
  have h657 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp4)) (T2Space (sp4)) fact317 h658
  exact h657
private theorem fact325 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (sp3)))
private theorem fact326 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h662 : Nonempty Unit := condition202
  have _h663 : Nonempty (sp3) := condition63
  propLogic192 _ _ _ _ _ Shared01.fact198 Shared01.fact203 fact30 fact266 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact327 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h666 : Nonempty Unit := condition202
  have _h667 : Nonempty (sp3) := condition63
  propLogic130 _ _ _ _ _ Shared01.fact198 Shared01.fact200 fact31 fact266 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact328 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact28 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (sp3)))
private theorem fact329 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h672 : Nonempty Unit := condition202
  have _h673 : Nonempty (sp3) := condition63
  propLogic193 _ _ _ _ _ Shared01.fact198 Shared01.fact216 fact32 fact266 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact330 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h676 : Nonempty Unit := condition202
  have _h677 : Nonempty (sp3) := condition63
  propLogic130 _ _ _ _ _ Shared01.fact198 Shared01.fact196 fact33 fact266 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (sp3)))
private theorem fact331 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h680 : Nonempty Unit := condition202
  have _h681 : Nonempty (sp3) := condition63
  propLogic214 _ _ _ _ _ Shared01.fact217 fact269 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (sp3)))
private theorem fact332 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact333 : ¬(PreconnectedSpace (sp2)) :=
  have _h687 : Nonempty Unit := condition202
  have _h688 : Nonempty (sp3) := condition63
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (sp3)))
private theorem fact334 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic110 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (sp3)))
private theorem fact335 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact333 fact334 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact336 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (sp3)))
private theorem fact337 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact333 fact336 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact338 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h698 : Nonempty Unit := condition202
  have _h699 : Nonempty (sp3) := condition63
  propLogic125 _ _ _ _ Shared01.fact198 fact266 fact45 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (sp3)))
private theorem fact339 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic110 _ _ _ fact34 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (sp3)))
private theorem fact340 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h704 : Nonempty Unit := condition202
  have _h705 : Nonempty (sp3) := condition63
  propLogic106 _ _ _ _ Shared01.fact198 Shared01.fact205 fact266 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (sp3)))
private theorem fact341 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic110 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (sp3)))
private theorem fact342 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ Shared03.fact188 Shared03.fact188 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact343 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic184 _ _ _ Shared03.fact188 fact342 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact344 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact211 fact343 Shared01.fact198 fact266 fact49 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (sp3)))
private theorem fact345 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact346 : T1Space (sp2) :=
  propLogic102 _ _ _ Shared01.fact215 fact51 («conditional_rule.sum-t1» (X := (Unit)) (Y := (sp3)))
private theorem fact347 : T2Space (sp2) :=
  propLogic102 _ _ _ Shared01.fact214 fact52 («conditional_rule.sum-t2» (X := (Unit)) (Y := (sp3)))
private theorem fact348 : ¬(CompactSpace (sp2)) :=
  propLogic110 _ _ _ fact53 («conditional_rule.sum-compact» (X := (Unit)) (Y := (sp3)))
private theorem fact349 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic102 _ _ _ Shared01.fact207 fact54 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (sp3)))
private theorem fact350 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ fact55 («conditional_rule.sum-finite» (X := (Unit)) (Y := (sp3)))
private theorem fact351 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared01.fact213 fact56 («conditional_rule.sum-t0» (X := (Unit)) (Y := (sp3)))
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
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨Shared02.fact288, Shared02.fact282, Shared02.fact281, Shared02.fact275, Shared02.fact293, Shared02.fact279, fact84, fact87, fact88, fact89, Shared02.fact283, fact91, Shared02.fact286, fact90, fact92, fact86, Shared02.fact291, Shared02.fact292, Shared02.fact277, fact93, Shared02.fact287, Shared02.fact278, Shared02.fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false Shared02.fact288) (dec_true Shared02.fact282) (dec_true Shared02.fact281) (dec_false Shared02.fact275) (dec_true Shared02.fact293) (dec_true Shared02.fact279) (dec_true fact84) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_true Shared02.fact283) (dec_true fact91) (dec_false Shared02.fact286) (dec_true fact90) (dec_true fact92) (dec_true fact86) (dec_true Shared02.fact291) (dec_true Shared02.fact292) (dec_true Shared02.fact277) (dec_false fact93) (dec_true Shared02.fact287) (dec_true Shared02.fact278) (dec_true Shared02.fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, Shared02.fact290, realises39⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact94, fact96, fact98, fact99, fact100, fact104, fact107, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact119, fact121, fact109, fact122, fact124, fact125, fact126, fact106, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact94) (dec_true fact96) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact104) (dec_false fact107) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact119) (dec_false fact121) (dec_false fact109) (dec_false fact122) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact106) (dec_true fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact108, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨Shared01.fact308, fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, Shared01.fact304, Shared01.fact307, fact137, Shared01.fact311, fact138, fact139, Shared01.fact296, Shared01.fact305, fact123, Shared01.fact301, Shared01.fact306, Shared01.fact302, Shared01.fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true Shared01.fact308) (dec_true fact127) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true Shared01.fact304) (dec_false Shared01.fact307) (dec_true fact137) (dec_false Shared01.fact311) (dec_false fact138) (dec_false fact139) (dec_false Shared01.fact296) (dec_false Shared01.fact305) (dec_true fact123) (dec_true Shared01.fact301) (dec_false Shared01.fact306) (dec_false Shared01.fact302) (dec_true Shared01.fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared01.fact295, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact142, fact144, fact146, fact147, fact148, fact153, fact155, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact166, fact168, fact157, fact169, fact170, fact171, fact172, fact154, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact142) (dec_true fact144) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_true fact153) (dec_false fact155) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact157) (dec_false fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_false fact154) (dec_true fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact156, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact173, fact176, fact177, fact178, fact179, fact180, fact181, fact184, fact187, fact189, fact190, fact191, fact192, fact193, fact194, fact196, fact183, fact197, fact198, fact185, fact199, fact188, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact173) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact184) (dec_false fact187) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_false fact183) (dec_false fact197) (dec_true fact198) (dec_false fact185) (dec_false fact199) (dec_false fact188) (dec_true fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact182, realises66⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact212, fact215, fact217, fact218, fact219, fact220, fact221, fact222, fact224, fact211, fact225, fact226, fact213, fact227, fact216, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact212) (dec_false fact215) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact211) (dec_false fact225) (dec_true fact226) (dec_false fact213) (dec_false fact227) (dec_false fact216) (dec_true fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact210, realises69⟩
-- 00110110011100001001000: sparse-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (T1Space TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(Finite TopologyByExample.Spaces.SparseGapGrid.X)) := ⟨fact231, fact230, fact236, fact234, fact229, fact237, fact233, fact238, fact239, fact235, fact240, fact241, fact243, fact249, fact250, fact251, fact244, fact254, fact246, fact257, fact259, fact248, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.Spaces.SparseGapGrid.X) = (fun i ↦ (593516 : Nat).testBit i.val) :=
  Core.mk_realises 593516 (dec_false fact231) (dec_false fact230) (dec_true fact236) (dec_true fact234) (dec_false fact229) (dec_true fact237) (dec_true fact233) (dec_false fact238) (dec_false fact239) (dec_true fact235) (dec_true fact240) (dec_true fact241) (dec_false fact243) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact244) (dec_false fact254) (dec_false fact246) (dec_true fact257) (dec_false fact259) (dec_false fact248) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593516 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact245, realises84⟩
-- 00000100000000101100100: sum(discrete-ordinal-limit-successors, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact260, fact261, fact262, fact263, fact264, fact268, fact270, fact271, fact274, fact276, fact277, fact278, fact279, fact280, fact282, fact283, fact284, fact285, fact286, fact272, fact287, fact275, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  Core.mk_realises 1261600 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact268) (dec_false fact270) (dec_false fact271) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact272) (dec_true fact287) (dec_false fact275) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact289, realises124⟩
-- 00110100001010000001000: closed-extension(sparse-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) := ⟨fact290, fact291, fact292, fact293, fact294, fact295, fact301, fact302, fact303, fact307, fact308, fact300, fact304, fact309, fact313, fact318, fact320, fact317, fact321, fact323, fact324, fact312, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)) = (fun i ↦ (529452 : Nat).testBit i.val) :=
  Core.mk_realises 529452 (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_true fact293) (dec_false fact294) (dec_true fact295) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact307) (dec_true fact308) (dec_false fact300) (dec_true fact304) (dec_false fact309) (dec_false fact313) (dec_false fact318) (dec_false fact320) (dec_false fact317) (dec_false fact321) (dec_true fact323) (dec_false fact324) (dec_false fact312) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529452 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)), inferInstance, fact314, realises174⟩
-- 01101100000010001100100: sum(one-point-space, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact335, fact337, fact338, fact339, fact340, fact341, fact344, fact345, fact346, fact347, fact348, fact333, fact349, fact336, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  Core.mk_realises 1249334 (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact333) (dec_true fact349) (dec_false fact336) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact351, realises178⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
