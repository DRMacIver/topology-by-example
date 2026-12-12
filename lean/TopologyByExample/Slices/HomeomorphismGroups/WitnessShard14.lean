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
import TopologyByExample.Spaces.Sierpinski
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
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp6)))
private theorem fact3 : CompactSpace (sp6) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp6) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp6) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp6)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp6) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp6) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact8 : ¬(Finite (sp6)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic228 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp6)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic1 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp6)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic12 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp6)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact14 : ¬(DiscreteTopology (sp6)) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp6)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic62 _ _ _ _ fact3 fact4 fact14 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (sp6)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp6)))
private theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact22 : T1Space (sp6) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp6)))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp6) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact24 : PreconnectedSpace (sp6) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact25 : TopologyByExample.CWComplexSpace (sp6) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact26 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic11 _ _ _ fact25 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp6)))
private theorem fact27 : T0Space (sp6) :=
  propLogic11 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp6)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic9 _ _ fact28 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp3)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp3) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp3)))
private theorem fact32 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp3)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic15 _ _ _ Shared03.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp3)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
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
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic15 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact42 : ¬(DiscreteTopology (sp3)) :=
  propLogic15 _ _ _ Shared03.fact207 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic93 _ _ _ fact39 fact42 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact44 : ¬(Countable (sp3)) :=
  propLogic15 _ _ _ Shared03.fact196 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic28 _ _ _ fact31 fact44 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic15 _ _ _ Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : SecondCountableTopology (sp3) :=
  propLogic185 _ _ _ Shared03.fact197 Shared02.fact297 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic56 _ _ _ fact48 fact34 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact51 : T1Space (sp3) :=
  propLogic185 _ _ _ Shared03.fact194 Shared02.fact303 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : T2Space (sp3) :=
  propLogic185 _ _ _ Shared03.fact189 Shared02.fact304 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(CompactSpace (sp3)) :=
  propLogic15 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic185 _ _ _ Shared03.fact211 Shared02.fact295 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact55 : ¬(Finite (sp3)) :=
  propLogic15 _ _ _ Shared03.fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : T0Space (sp3) :=
  propLogic185 _ _ _ Shared03.fact214 Shared02.fact300 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic82 _ _ fact29 («conditional_rule.closed-extension-rigid» (X := (sp3)))
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact30 («conditional_rule.closed-extension-finite-homeo» (X := (sp3)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := (sp3)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic82 _ _ fact28 («conditional_rule.closed-extension-abelian-homeo» (X := (sp3)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact32 («conditional_rule.closed-extension-torsion-homeo» (X := (sp3)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic73 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty (sp3) := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h96
  have h95 : Nonempty (sp3) := inferInstance
  exact h95
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h97 : Nonempty (sp3) := condition63
  propLogic156 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact65 : T0Space (sp1) :=
  propLogic73 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp3)))
private theorem fact66 : ¬(T1Space (sp1)) :=
  have _h103 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.closed-extension-not-t1» (X := (sp3)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact67 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic82 _ _ fact45 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp3)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h113 : Nonempty (sp3) := condition63
  propLogic157 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp3)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic81 _ («conditional_rule.closed-extension-hfpp» (X := (sp3)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h120 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.closed-extension-not-cdh» (X := (sp3)))
private theorem fact75 : ¬(T2Space (sp1)) :=
  have _h124 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.closed-extension-not-t2» (X := (sp3)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ _ fact65 fact75 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact77 : ¬(CompactSpace (sp1)) :=
  propLogic82 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp3)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic81 _ («conditional_rule.closed-extension-path-connected» (X := (sp3)))
private theorem fact79 : PreconnectedSpace (sp1) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h137 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp3)))
private theorem fact82 : ¬(DiscreteTopology (sp1)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact83 : ¬(Finite (sp1)) :=
  propLogic82 _ _ fact55 («conditional_rule.closed-extension-finite» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h145 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h145
private theorem fact85 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h146 : Nonempty TopologyByExample.ThreePointDiscrete := condition84
  propLogic3 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact86 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact87 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact88 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic28 _ _ _ Shared03.fact275 Shared03.fact272 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact90 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact91 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact92 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic1 _ _ _ Shared03.fact275 Shared03.fact281 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact93 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact94 : Finite (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact270 Shared01.fact270 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact95 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact96 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact97 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact98 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact99 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact285 Shared01.fact285 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact100 : TopologyByExample.AnticompactSpace Prop :=
  propLogic3 _ _ Shared01.fact270 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Prop)))
private theorem fact101 : TopologyByExample.AnticompactSpace (Prop × Prop) :=
  propLogic207 _ _ fact100 fact100 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact102 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic18 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (Prop × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty Prop := by
  have h178 : Nonempty Prop := inferInstance
  exact h178
private theorem fact104 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h179 : Nonempty Prop := condition103
  propLogic14 _ _ Shared01.fact281 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic7 _ _ _ fact99 fact104 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact106 : T0Space (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact272 Shared01.fact272 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact107 : ¬(T1Space (Prop × Prop)) :=
  have _h186 : Nonempty Prop := condition103
  have _h187 : Nonempty Prop := condition103
  propLogic206 _ _ Shared01.fact273 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic1 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact109 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic88 _ _ _ _ fact97 fact106 fact104 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic9 _ _ fact105 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact282 Shared01.fact282 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact112 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic8 _ _ _ fact99 fact104 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact113 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact114 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic88 _ _ _ _ fact97 fact106 fact104 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact115 : Countable Prop :=
  propLogic3 _ _ Shared01.fact270 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact116 : Countable (Prop × Prop) :=
  propLogic207 _ _ fact115 fact115 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact117 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic32 _ _ _ fact116 fact104 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact118 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h208 : Nonempty Prop := condition103
  have _h209 : Nonempty Prop := condition103
  propLogic206 _ _ Shared01.fact276 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact120 : ¬(T2Space (Prop × Prop)) :=
  have _h213 : Nonempty Prop := condition103
  have _h214 : Nonempty Prop := condition103
  propLogic206 _ _ Shared01.fact279 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact121 : CompactSpace (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact271 Shared01.fact271 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact122 : PreconnectedSpace (Prop × Prop) :=
  propLogic207 _ _ Shared01.fact278 Shared01.fact278 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact123 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h221 : Nonempty Prop := condition103
  have _h222 : Nonempty Prop := condition103
  propLogic206 _ _ Shared01.fact280 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact124 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic0 _ _ Shared01.fact270 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact125 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact126 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic3 _ _ Shared01.fact284 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact127 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact128 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic3 _ _ Shared01.fact270 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic4 _ _ Shared01.fact283 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Prop)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic1 _ _ _ Shared01.fact272 Shared01.fact273 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact131 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic9 _ _ fact130 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact132 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic9 _ _ fact129 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact133 : BaireSpace Prop :=
  propLogic3 _ _ Shared01.fact285 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Prop)))
private theorem fact134 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
private theorem fact135 : TopologyByExample.CountableDimensionalSpace Prop :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (Prop)))
private theorem fact136 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  have _h247 : Nonempty Prop := condition103
  propLogic229 _ _ _ _ _ fact133 fact134 fact135 Shared01.fact272 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t0-nonempty-implies-hfpp» (X := (Prop)))
private theorem fact137 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic56 _ _ _ Shared01.fact286 Shared01.fact283 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Prop)))
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic1 _ _ _ Shared01.fact272 Shared01.fact279 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty TopologyByExample.FourPointCrown := by
  have h254 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty TopologyByExample.SierpinskiCube := by
  have h256 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h256
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h255 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h257 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic95 _ _ _ Shared03.fact176 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact142 : Finite (sp5) :=
  propLogic2 _ _ _ Shared03.fact159 Shared00.fact241 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact143 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp5)))
private theorem fact144 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp5)))
private theorem fact145 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h266 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h267 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic34 _ _ _ Shared00.fact240 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact146 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp5)))
private theorem fact147 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic2 _ _ _ Shared03.fact177 Shared00.fact261 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact148 : TopologyByExample.AnticompactSpace TopologyByExample.FourPointCrown :=
  propLogic3 _ _ Shared03.fact159 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact149 : TopologyByExample.AnticompactSpace TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ Shared00.fact241 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact150 : TopologyByExample.AnticompactSpace (sp5) :=
  propLogic2 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact151 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic18 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact152 : ¬(DiscreteTopology (sp5)) :=
  have _h283 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic80 _ _ Shared03.fact172 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact153 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic7 _ _ _ fact147 fact152 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact154 : T0Space (sp5) :=
  propLogic2 _ _ _ Shared03.fact162 Shared00.fact244 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact155 : ¬(T1Space (sp5)) :=
  have _h290 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h291 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic91 _ _ _ Shared03.fact163 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact156 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic1 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact157 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact156 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact158 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact153 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact159 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic2 _ _ _ Shared03.fact173 Shared00.fact256 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact160 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic8 _ _ _ fact147 fact152 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact161 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h303 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h304 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic95 _ _ _ Shared03.fact174 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact162 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact160 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact163 : Countable TopologyByExample.FourPointCrown :=
  propLogic3 _ _ Shared03.fact159 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact164 : Countable (sp5) :=
  propLogic2 _ _ _ fact163 Shared00.fact250 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic32 _ _ _ fact164 fact152 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp5)) (h2 := h2))
private theorem fact166 : ¬(CompletelyRegularSpace (sp5)) :=
  have _h316 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h317 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic91 _ _ _ Shared03.fact166 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact168 : ¬(T2Space (sp5)) :=
  have _h321 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h322 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic91 _ _ _ Shared03.fact170 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact169 : CompactSpace (sp5) :=
  propLogic2 _ _ _ Shared03.fact160 Shared00.fact242 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact170 : PreconnectedSpace (sp5) :=
  propLogic2 _ _ _ Shared03.fact167 Shared00.fact249 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact171 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h329 : Nonempty TopologyByExample.FourPointCrown := condition139
  have _h330 : Nonempty TopologyByExample.SierpinskiCube := condition140
  propLogic91 _ _ _ Shared03.fact171 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact172 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic109 _ _ _ Shared03.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h335 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nonempty Bool := by
  have h338 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h338
  have h337 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h338
    exact (inferInstance))
  exact h337
private theorem fact175 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h336 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h339 : Nonempty Bool := condition174
  propLogic176 _ _ _ _ _ Shared00.fact249 Shared03.fact156 Shared00.fact254 Shared03.fact137 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact176 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h342 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h343 : Nonempty Bool := condition174
  propLogic176 _ _ _ _ _ Shared00.fact249 Shared03.fact156 Shared00.fact255 Shared03.fact138 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact177 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic101 _ _ _ Shared00.fact240 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact178 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h348 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h349 : Nonempty Bool := condition174
  propLogic176 _ _ _ _ _ Shared00.fact249 Shared03.fact156 Shared00.fact264 Shared03.fact155 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact179 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h352 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h353 : Nonempty Bool := condition174
  propLogic110 _ _ _ _ _ Shared00.fact249 Shared03.fact156 Shared00.fact243 Shared03.fact132 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h356 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h357 : Nonempty Bool := condition174
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact249 Shared03.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact181 : T0Space (sp7) :=
  propLogic104 _ _ _ Shared00.fact244 Shared03.fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact182 : ¬(T1Space (sp7)) :=
  propLogic103 _ _ _ Shared00.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic1 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact184 : ¬(PreconnectedSpace (sp7)) :=
  have _h367 : Nonempty TopologyByExample.SierpinskiCube := condition140
  have _h368 : Nonempty Bool := condition174
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact185 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic103 _ _ _ Shared00.fact265 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact184 fact185 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact187 : ¬(DiscreteTopology (sp7)) :=
  propLogic103 _ _ _ Shared00.fact252 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact184 fact187 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact189 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic24 _ _ _ Shared00.fact256 Shared03.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic103 _ _ _ Shared00.fact260 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact191 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h382 : Nontrivial TopologyByExample.SierpinskiCube := condition173
  have _h383 : Nonempty Bool := condition174
  propLogic94 _ _ _ _ Shared00.fact249 Shared03.fact156 Shared00.fact257 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic103 _ _ _ Shared00.fact263 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic177 _ _ _ _ _ _ _ Shared00.fact262 Shared03.fact149 Shared00.fact261 Shared00.fact252 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact194 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic103 _ _ _ Shared00.fact248 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact196 : ¬(T2Space (sp7)) :=
  propLogic103 _ _ _ Shared00.fact258 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact197 : CompactSpace (sp7) :=
  propLogic104 _ _ _ Shared00.fact242 Shared03.fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact198 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic103 _ _ _ Shared00.fact259 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact199 : Finite (sp7) :=
  propLogic104 _ _ _ Shared00.fact241 Shared03.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition200 : Nontrivial Prop := by
  have h402 : Nontrivial Prop := inferInstance
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty Unit := by
  have h404 : Nonempty Unit := inferInstance
  exact h404
private theorem fact202 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h403 : Nontrivial Prop := condition200
  have _h405 : Nonempty Unit := condition201
  propLogic230 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact278 Shared00.fact180 Shared01.fact284 Shared00.fact154 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact203 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h408 : Nontrivial Prop := condition200
  have _h409 : Nonempty Unit := condition201
  propLogic180 _ _ _ _ _ Shared01.fact278 Shared00.fact180 fact124 Shared00.fact166 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact204 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h412 : Nontrivial Prop := condition200
  have _h413 : Nonempty Unit := condition201
  propLogic180 _ _ _ _ _ Shared01.fact278 Shared00.fact180 fact125 Shared00.fact163 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact205 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h416 : Nontrivial Prop := condition200
  have _h417 : Nonempty Unit := condition201
  propLogic36 _ _ _ _ _ Shared01.fact278 Shared00.fact180 fact126 Shared00.fact155 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact206 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h420 : Nontrivial Prop := condition200
  have _h421 : Nonempty Unit := condition201
  propLogic180 _ _ _ _ _ Shared01.fact278 Shared00.fact180 fact127 Shared00.fact179 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact207 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h424 : Nontrivial Prop := condition200
  have _h425 : Nonempty Unit := condition201
  propLogic36 _ _ _ _ _ Shared01.fact278 Shared00.fact180 fact128 Shared00.fact159 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h428 : Nontrivial Prop := condition200
  have _h429 : Nonempty Unit := condition201
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact278 Shared00.fact180 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact209 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic39 _ _ _ Shared01.fact272 Shared00.fact176 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact210 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact273 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact211 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic1 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact212 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h439 : Nonempty Prop := condition103
  have _h440 : Nonempty Unit := condition201
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact213 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact288 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact214 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic92 _ _ _ fact212 fact213 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact215 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact281 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact216 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic93 _ _ _ fact212 fact215 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact217 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic2 _ _ _ Shared01.fact282 Shared00.fact167 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact218 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact283 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact219 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h454 : Nontrivial Prop := condition200
  have _h455 : Nonempty Unit := condition201
  propLogic94 _ _ _ _ Shared01.fact278 Shared00.fact180 fact136 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact220 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Prop)) (Y := (Unit)))
private theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic145 _ _ _ _ _ _ _ Shared01.fact286 Shared00.fact173 Shared01.fact285 Shared01.fact281 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact222 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact276 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact224 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact279 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact225 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic39 _ _ _ Shared01.fact271 Shared00.fact158 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic91 _ _ _ Shared01.fact280 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact227 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic39 _ _ _ Shared01.fact270 Shared00.fact165 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
private theorem fact228 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h475 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h474 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact228 h475
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h476 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h473 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic9 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact229 h476
  exact h473
private theorem fact231 : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
private theorem fact232 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.homogeneous
private theorem fact233 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h479 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h478 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact232 fact233 h479
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := by
  have h480 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h477 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := propLogic12 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact231 fact234 h480
  exact h477
private theorem fact236 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.compactOpen
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h482 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h481 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic21 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact233 fact228 h482
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h484 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h483 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic9 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact237 h484
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h486 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h485 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic3 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact232 h486
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h488 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h487 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact232 h488
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h491 : (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h490 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact228 h491
  exact h490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h492 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h489 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := propLogic56 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact234 fact241 h492
  exact h489
private theorem fact243 : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := by
  have h495 : (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h494 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := propLogic3 (T0Space TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact243 h495
  exact h494
private theorem fact245 : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h498 : (Finite TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h497 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := propLogic9 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact245 h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h499 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h496 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogic21 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact233 fact246 h499
  exact h496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h500 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : T0Space TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h493 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic88 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact233 fact244 fact247 h500
  exact h493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h502 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h501 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic32 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) fact231 fact247 h502
  exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h504 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h503 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact237 h504
  exact h503
private theorem fact251 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.MultipleLimits.grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h507 : (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h506 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact251 h507
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h508 : (T2Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T2Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h505 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := propLogic9 (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) fact252 h508
  exact h505
private theorem fact254 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h511 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h510 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact254 h511
  exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h512 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h509 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic3 (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact255 h512
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h515 : (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h514 : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic20 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact254 fact245 h515
  exact h514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h516 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h513 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact257 h516
  exact h513
private theorem fact259 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic95 _ _ _ Shared00.fact93 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact260 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ Shared00.fact84 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact261 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ Shared00.fact83 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact262 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ Shared00.fact75 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact263 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ Shared00.fact99 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact264 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic231 _ _ Shared03.fact209 Shared03.fact209 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact265 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic232 _ _ _ Shared03.fact209 fact264 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h533 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h533
  have h534 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h533
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h534
  have h532 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h533
    let h_infinite := h534
    exact (inferInstance))
  exact h532
private theorem fact267 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h535 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition266
  have _h536 : Nonempty (sp3) := condition63
  propLogic120 _ _ _ _ _ Shared00.fact73 Shared00.fact80 fact33 fact265 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact268 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic15 _ _ _ Shared03.fact217 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h541 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition266
  have _h542 : Nonempty (sp3) := condition63
  propLogic220 _ _ _ _ _ Shared00.fact102 fact268 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact271 : ¬(PreconnectedSpace (sp0)) :=
  have _h548 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition266
  have _h549 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact272 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic37 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact273 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact271 fact272 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact274 : ¬(DiscreteTopology (sp0)) :=
  propLogic37 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact275 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic93 _ _ _ fact271 fact274 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact276 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h559 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition266
  have _h560 : Nonempty (sp3) := condition63
  propLogic127 _ _ _ _ Shared00.fact73 fact265 fact45 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact277 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic37 _ _ _ fact34 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact278 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic99 _ _ _ Shared00.fact88 fact46 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact279 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic37 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact280 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic91 _ _ _ Shared00.fact95 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact281 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic45 _ _ fact280 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact282 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact283 : T1Space (sp0) :=
  propLogic39 _ _ _ Shared00.fact98 fact51 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact284 : T2Space (sp0) :=
  propLogic39 _ _ _ Shared00.fact97 fact52 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact285 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared00.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact286 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic39 _ _ _ Shared00.fact90 fact54 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact287 : ¬(Finite (sp0)) :=
  propLogic91 _ _ _ Shared00.fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
private theorem fact288 : T0Space (sp0) :=
  propLogic39 _ _ _ Shared00.fact96 fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h587 : ((TopologyByExample.RigidSpace (sp4)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp4)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h586 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic82 (TopologyByExample.RigidSpace (sp4)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact230 h587
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h589 : ((TopologyByExample.FiniteHomeomorphismGroup (sp4)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp4)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h588 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic82 (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact229 h589
  exact h588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h591 : ((TopologyByExample.CountableHomeomorphismGroup (sp4)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp4)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h590 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic73 (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact235 h591
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h593 : ((TopologyByExample.AbelianHomeomorphismGroup (sp4)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp4)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h592 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic73 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact233 h593
  exact h592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
  have h595 : ((TopologyByExample.TorsionHomeomorphismGroup (sp4)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp4)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h594 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) := propLogic82 (TopologyByExample.TorsionHomeomorphismGroup (sp4)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact228 h595
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.CompactOpenHomeoGroup (sp4) := by
  have h597 : ((TopologyByExample.CompactOpenHomeoGroup (sp4)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp4)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h596 : TopologyByExample.CompactOpenHomeoGroup (sp4) := propLogic73 (TopologyByExample.CompactOpenHomeoGroup (sp4)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) fact236 h597
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : Countable (sp4) := by
  have h601 : ((Countable (sp4)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp4)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X))
  have h600 : Countable (sp4) := propLogic73 (Countable (sp4)) (Countable TopologyByExample.Spaces.SparseGapGrid.X) fact231 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : BaireSpace (sp4) := by
  have h603 : (((BaireSpace (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp4))))
  have h602 : BaireSpace (sp4) := propLogic81 (BaireSpace (sp4)) h603
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h606 : (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h605 : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := propLogic29 (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact243 fact247 h606
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(AlexandrovDiscrete (sp4)) := by
  have h607 : (((AlexandrovDiscrete (sp4)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp4)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X)))
  have h604 : ¬(AlexandrovDiscrete (sp4)) := propLogic80 (AlexandrovDiscrete (sp4)) (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) fact297 h607
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) := by
  have h608 : (Countable (sp4)) → (BaireSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) → (AlexandrovDiscrete (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : Countable (sp4) := h1
    let : BaireSpace (sp4) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp4) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp4))
  have h599 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) := propLogic181 (AlexandrovDiscrete (sp4)) (BaireSpace (sp4)) (Countable (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact295 fact296 fact298 h608
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := by
  have h609 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h598 : ¬(TopologyByExample.HomogeneousSpace (sp4)) := propLogic4 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact299 h609
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := by
  have h611 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h610 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) := propLogic21 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact292 fact293 h611
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h613 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp4))
  have h612 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) fact301 h613
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := by
  have h616 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp4))))
  have h615 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := propLogic81 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(Finite (sp4)) := by
  have h619 : ((Finite (sp4)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp4)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X))
  have h618 : ¬(Finite (sp4)) := propLogic82 (Finite (sp4)) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact246 h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(Subsingleton (sp4)) := by
  have h620 : (Subsingleton (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : Subsingleton (sp4) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp4))
  have h617 : ¬(Subsingleton (sp4)) := propLogic9 (Finite (sp4)) (Subsingleton (sp4)) fact304 h620
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := by
  have h621 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h614 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) := propLogic16 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact303 fact305 h621
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h623 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp4)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h622 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic73 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact239 h623
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h625 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h624 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic9 (TopologyByExample.OpenOrbitsSpace (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) fact299 h625
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h630 : (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h629 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic233 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact243 fact233 fact246 h630
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace (sp4)) := by
  have h631 : ((TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h628 : ¬(TopologyByExample.ScatteredSpace (sp4)) := propLogic82 (TopologyByExample.ScatteredSpace (sp4)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) fact309 h631
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(DiscreteTopology (sp4)) := by
  have h632 : (DiscreteTopology (sp4)) → (TopologyByExample.ScatteredSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : DiscreteTopology (sp4) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp4))
  have h627 : ¬(DiscreteTopology (sp4)) := propLogic4 (DiscreteTopology (sp4)) (TopologyByExample.ScatteredSpace (sp4)) fact310 h632
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h633 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h626 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic32 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact295 fact311 h633
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : T0Space (sp4) := by
  have h636 : ((T0Space (sp4)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp4)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X))
  have h635 : T0Space (sp4) := propLogic73 (T0Space (sp4)) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact244 h636
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h640 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h639 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic60 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact254 fact243 fact241 h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp4)) := by
  have h641 : ((TopologyByExample.SoberSpace (sp4)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp4)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h638 : ¬(TopologyByExample.SoberSpace (sp4)) := propLogic82 (TopologyByExample.SoberSpace (sp4)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) fact314 h641
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(T2Space (sp4)) := by
  have h642 : (T2Space (sp4)) → (TopologyByExample.SoberSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp4))
  have h637 : ¬(T2Space (sp4)) := propLogic9 (TopologyByExample.SoberSpace (sp4)) (T2Space (sp4)) fact315 h642
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h643 : (T0Space (sp4)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (T2Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : T0Space (sp4) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp4))
  have h634 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (T0Space (sp4)) (T2Space (sp4)) fact313 fact316 h643
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(T1Space (sp4)) := by
  have h645 : (Countable (sp4)) → (BaireSpace (sp4)) → (T1Space (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3 h4
    let : Countable (sp4) := h1
    let : BaireSpace (sp4) := h2
    let : T1Space (sp4) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp4))
  have h644 : ¬(T1Space (sp4)) := propLogic182 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (BaireSpace (sp4)) (Countable (sp4)) (Finite (sp4)) (T1Space (sp4)) fact295 fact296 fact292 fact304 h645
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(CompactSpace (sp4)) := by
  have h647 : ((CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h646 : ¬(CompactSpace (sp4)) := propLogic82 (CompactSpace (sp4)) (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact245 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.PathPreconnectedSpace (sp4) := by
  have h650 : (((TopologyByExample.PathPreconnectedSpace (sp4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp4))))
  have h649 : TopologyByExample.PathPreconnectedSpace (sp4) := propLogic81 (TopologyByExample.PathPreconnectedSpace (sp4)) h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : PreconnectedSpace (sp4) := by
  have h651 : (TopologyByExample.PathPreconnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp4) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h648 : PreconnectedSpace (sp4) := propLogic3 (PreconnectedSpace (sp4)) (TopologyByExample.PathPreconnectedSpace (sp4)) fact320 h651
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h653 : (TopologicalSpace.MetrizableSpace (sp4)) → (T2Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp4))
  have h652 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic4 (TopologicalSpace.MetrizableSpace (sp4)) (T2Space (sp4)) fact316 h653
  exact h652
private theorem fact323 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic109 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (sp3)))
private theorem fact324 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h657 : Nonempty Unit := condition201
  have _h658 : Nonempty (sp3) := condition63
  propLogic193 _ _ _ _ _ Shared00.fact161 Shared00.fact166 fact30 fact265 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact325 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h661 : Nonempty Unit := condition201
  have _h662 : Nonempty (sp3) := condition63
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact163 fact31 fact265 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact326 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact28 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (sp3)))
private theorem fact327 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h667 : Nonempty Unit := condition201
  have _h668 : Nonempty (sp3) := condition63
  propLogic194 _ _ _ _ _ Shared00.fact161 Shared00.fact179 fact32 fact265 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (sp3)))
private theorem fact328 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h671 : Nonempty Unit := condition201
  have _h672 : Nonempty (sp3) := condition63
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact159 fact33 fact265 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (sp3)))
private theorem fact329 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h675 : Nonempty Unit := condition201
  have _h676 : Nonempty (sp3) := condition63
  propLogic215 _ _ _ _ _ Shared00.fact180 fact268 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (sp3)))
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact331 : ¬(PreconnectedSpace (sp2)) :=
  have _h682 : Nonempty Unit := condition201
  have _h683 : Nonempty (sp3) := condition63
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (sp3)))
private theorem fact332 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic112 _ _ _ fact40 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (sp3)))
private theorem fact333 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact331 fact332 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact334 : ¬(DiscreteTopology (sp2)) :=
  propLogic112 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (sp3)))
private theorem fact335 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact331 fact334 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact336 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h693 : Nonempty Unit := condition201
  have _h694 : Nonempty (sp3) := condition63
  propLogic127 _ _ _ _ Shared00.fact161 fact265 fact45 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (sp3)))
private theorem fact337 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic112 _ _ _ fact34 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (sp3)))
private theorem fact338 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h699 : Nonempty Unit := condition201
  have _h700 : Nonempty (sp3) := condition63
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 fact265 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (sp3)))
private theorem fact339 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic112 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (sp3)))
private theorem fact340 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ Shared03.fact198 Shared03.fact198 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact341 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic185 _ _ _ Shared03.fact198 fact340 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact342 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact174 fact341 Shared00.fact161 fact265 fact49 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (sp3)))
private theorem fact343 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact344 : T1Space (sp2) :=
  propLogic104 _ _ _ Shared00.fact178 fact51 («conditional_rule.sum-t1» (X := (Unit)) (Y := (sp3)))
private theorem fact345 : T2Space (sp2) :=
  propLogic104 _ _ _ Shared00.fact177 fact52 («conditional_rule.sum-t2» (X := (Unit)) (Y := (sp3)))
private theorem fact346 : ¬(CompactSpace (sp2)) :=
  propLogic112 _ _ _ fact53 («conditional_rule.sum-compact» (X := (Unit)) (Y := (sp3)))
private theorem fact347 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic104 _ _ _ Shared00.fact170 fact54 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (sp3)))
private theorem fact348 : ¬(Finite (sp2)) :=
  propLogic112 _ _ _ fact55 («conditional_rule.sum-finite» (X := (Unit)) (Y := (sp3)))
private theorem fact349 : T0Space (sp2) :=
  propLogic104 _ _ _ Shared00.fact176 fact56 («conditional_rule.sum-t0» (X := (Unit)) (Y := (sp3)))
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
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨Shared03.fact284, Shared03.fact278, Shared03.fact279, Shared03.fact272, Shared03.fact289, Shared03.fact276, fact87, fact86, fact88, fact89, Shared03.fact280, fact91, Shared03.fact282, fact90, Shared03.fact277, fact85, Shared03.fact288, Shared03.fact287, Shared03.fact274, fact92, Shared03.fact283, Shared03.fact275, Shared03.fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false Shared03.fact284) (dec_true Shared03.fact278) (dec_true Shared03.fact279) (dec_false Shared03.fact272) (dec_true Shared03.fact289) (dec_true Shared03.fact276) (dec_true fact87) (dec_true fact86) (dec_true fact88) (dec_false fact89) (dec_true Shared03.fact280) (dec_true fact91) (dec_false Shared03.fact282) (dec_true fact90) (dec_true Shared03.fact277) (dec_true fact85) (dec_true Shared03.fact288) (dec_true Shared03.fact287) (dec_true Shared03.fact274) (dec_false fact92) (dec_true Shared03.fact283) (dec_true Shared03.fact275) (dec_true Shared03.fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, Shared03.fact286, realises39⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact93, fact95, fact96, fact97, fact98, fact102, fact105, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact117, fact119, fact107, fact120, fact121, fact122, fact123, fact104, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact93) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_true fact102) (dec_false fact105) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact117) (dec_false fact119) (dec_false fact107) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact104) (dec_true fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact106, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨Shared01.fact284, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, Shared01.fact282, Shared01.fact283, fact136, Shared01.fact287, fact137, fact138, Shared01.fact273, Shared01.fact279, Shared01.fact271, Shared01.fact278, Shared01.fact280, Shared01.fact281, Shared01.fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true Shared01.fact284) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true Shared01.fact282) (dec_false Shared01.fact283) (dec_true fact136) (dec_false Shared01.fact287) (dec_false fact137) (dec_false fact138) (dec_false Shared01.fact273) (dec_false Shared01.fact279) (dec_true Shared01.fact271) (dec_true Shared01.fact278) (dec_false Shared01.fact280) (dec_false Shared01.fact281) (dec_true Shared01.fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared01.fact272, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact141, fact143, fact144, fact145, fact146, fact151, fact153, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact165, fact167, fact155, fact168, fact169, fact170, fact171, fact152, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact141) (dec_true fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_true fact151) (dec_false fact153) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact167) (dec_false fact155) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_false fact152) (dec_true fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact154, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact172, fact175, fact176, fact177, fact178, fact179, fact180, fact183, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact195, fact182, fact196, fact197, fact184, fact198, fact187, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact172) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_false fact183) (dec_false fact186) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact182) (dec_false fact196) (dec_true fact197) (dec_false fact184) (dec_false fact198) (dec_false fact187) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact181, realises66⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact211, fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact210, fact224, fact225, fact212, fact226, fact215, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_false fact208) (dec_false fact211) (dec_false fact214) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact210) (dec_false fact224) (dec_true fact225) (dec_false fact212) (dec_false fact226) (dec_false fact215) (dec_true fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact209, realises69⟩
-- 00110110011100001001000: sparse-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (T1Space TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(Finite TopologyByExample.Spaces.SparseGapGrid.X)) := ⟨fact230, fact229, fact235, fact233, fact228, fact236, fact232, fact237, fact238, fact234, fact239, fact240, fact242, fact248, fact249, fact250, fact243, fact253, fact245, fact256, fact258, fact247, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.Spaces.SparseGapGrid.X) = (fun i ↦ (593516 : Nat).testBit i.val) :=
  Core.mk_realises 593516 (dec_false fact230) (dec_false fact229) (dec_true fact235) (dec_true fact233) (dec_false fact228) (dec_true fact236) (dec_true fact232) (dec_false fact237) (dec_false fact238) (dec_true fact234) (dec_true fact239) (dec_true fact240) (dec_false fact242) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact243) (dec_false fact253) (dec_false fact245) (dec_true fact256) (dec_false fact258) (dec_false fact247) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593516 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact244, realises84⟩
-- 00000100000000101100100: sum(discrete-ordinal-limit-successors, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact259, fact260, fact261, fact262, fact263, fact267, fact269, fact270, fact273, fact275, fact276, fact277, fact278, fact279, fact281, fact282, fact283, fact284, fact285, fact271, fact286, fact274, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  Core.mk_realises 1261600 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact267) (dec_false fact269) (dec_false fact270) (dec_false fact273) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact281) (dec_false fact282) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_false fact271) (dec_true fact286) (dec_false fact274) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact288, realises124⟩
-- 00110100001010000001000: closed-extension(sparse-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) := ⟨fact289, fact290, fact291, fact292, fact293, fact294, fact300, fact301, fact302, fact306, fact307, fact299, fact303, fact308, fact312, fact317, fact318, fact316, fact319, fact321, fact322, fact311, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)) = (fun i ↦ (529452 : Nat).testBit i.val) :=
  Core.mk_realises 529452 (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_true fact294) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact306) (dec_true fact307) (dec_false fact299) (dec_true fact303) (dec_false fact308) (dec_false fact312) (dec_false fact317) (dec_false fact318) (dec_false fact316) (dec_false fact319) (dec_true fact321) (dec_false fact322) (dec_false fact311) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529452 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)), inferInstance, fact313, realises174⟩
-- 01101100000010001100100: sum(one-point-space, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact333, fact335, fact336, fact337, fact338, fact339, fact342, fact343, fact344, fact345, fact346, fact331, fact347, fact334, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  Core.mk_realises 1249334 (dec_false fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_false fact331) (dec_true fact347) (dec_false fact334) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, fact349, realises178⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
