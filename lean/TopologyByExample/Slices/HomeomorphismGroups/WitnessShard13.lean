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
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact3 : CompactSpace (sp2) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp2) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp2) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact8 : ¬(Finite (sp2)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic160 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic29 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic16 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ _ fact3 fact4 fact14 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (sp2)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp2)))
private theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact18 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact22 : T1Space (sp2) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp2)))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp2) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact24 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact25 : TopologyByExample.CWComplexSpace (sp2) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact26 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic15 _ _ _ fact25 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp2)))
private theorem fact27 : T0Space (sp2) :=
  propLogic15 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp2)))
private theorem fact28 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
private theorem fact29 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic11 _ _ fact28 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp1)))
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp1)))
private theorem fact32 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact96 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp1)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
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
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact101 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic61 _ _ _ fact39 fact40 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact42 : ¬(DiscreteTopology (sp1)) :=
  propLogic94 _ _ _ Shared00.fact91 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic51 _ _ _ fact39 fact42 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact44 : ¬(Countable (sp1)) :=
  propLogic94 _ _ _ Shared02.fact110 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic9 _ _ _ fact31 fact44 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp1)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact48 : SecondCountableTopology (sp1) :=
  propLogic144 _ _ _ Shared02.fact118 Shared02.fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic44 _ _ _ fact48 fact34 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact51 : T1Space (sp1) :=
  propLogic144 _ _ _ Shared02.fact106 Shared02.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : T2Space (sp1) :=
  propLogic144 _ _ _ Shared02.fact105 Shared02.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(CompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact99 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic144 _ _ _ Shared02.fact115 Shared02.fact116 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact55 : ¬(Finite (sp1)) :=
  propLogic94 _ _ _ Shared02.fact109 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact56 : T0Space (sp1) :=
  propLogic144 _ _ _ Shared02.fact120 Shared02.fact121 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic112 _ _ fact29 («conditional_rule.closed-extension-rigid» (X := (sp1)))
private theorem fact58 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic41 _ _ fact30 («conditional_rule.closed-extension-finite-homeo» (X := (sp1)))
private theorem fact59 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic41 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := (sp1)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic112 _ _ fact28 («conditional_rule.closed-extension-abelian-homeo» (X := (sp1)))
private theorem fact61 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic41 _ _ fact32 («conditional_rule.closed-extension-torsion-homeo» (X := (sp1)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic41 _ _ fact33 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty (sp1) := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := condition37
  let : Nonempty TopologyByExample.OpenRigidDendrite := h96
  have h95 : Nonempty (sp1) := inferInstance
  exact h95
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h97 : Nonempty (sp1) := condition63
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact65 : T0Space (sp0) :=
  propLogic41 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp1)))
private theorem fact66 : ¬(T1Space (sp0)) :=
  have _h103 : Nonempty (sp1) := condition63
  propLogic59 _ («conditional_rule.closed-extension-not-t1» (X := (sp1)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic29 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact67 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic112 _ _ fact45 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp1)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h113 : Nonempty (sp1) := condition63
  propLogic104 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp1)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic105 _ («conditional_rule.closed-extension-hfpp» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h120 : Nonempty (sp1) := condition63
  propLogic59 _ («conditional_rule.closed-extension-not-cdh» (X := (sp1)))
private theorem fact75 : ¬(T2Space (sp0)) :=
  have _h124 : Nonempty (sp1) := condition63
  propLogic59 _ («conditional_rule.closed-extension-not-t2» (X := (sp1)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic29 _ _ _ fact65 fact75 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact77 : ¬(CompactSpace (sp0)) :=
  propLogic112 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp1)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic105 _ («conditional_rule.closed-extension-path-connected» (X := (sp1)))
private theorem fact79 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h137 : Nonempty (sp1) := condition63
  propLogic59 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp1)))
private theorem fact82 : ¬(DiscreteTopology (sp0)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact83 : ¬(Finite (sp0)) :=
  propLogic112 _ _ fact55 («conditional_rule.closed-extension-finite» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact85 : Finite (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact105 Shared01.fact105 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact86 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact87 : TopologyByExample.CountableEndomorphisms (Prop × Prop) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Prop × Prop)))
private theorem fact88 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact89 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact90 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop × Prop)))
private theorem fact92 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact121 Shared01.fact121 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty Prop := by
  have h158 : Nonempty Prop := inferInstance
  exact h158
private theorem fact94 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h159 : Nonempty Prop := condition93
  propLogic24 _ _ Shared01.fact113 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic77 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact96 : T0Space (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact122 Shared01.fact122 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact97 : ¬(T1Space (Prop × Prop)) :=
  have _h166 : Nonempty Prop := condition93
  have _h167 : Nonempty Prop := condition93
  propLogic36 _ _ Shared01.fact117 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic29 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact99 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic111 _ _ _ _ fact89 fact96 fact94 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic11 _ _ fact95 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact101 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact115 Shared01.fact115 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact102 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic8 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact103 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact104 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic111 _ _ _ _ fact89 fact96 fact94 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact105 : Countable (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact110 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic78 _ _ _ fact105 fact94 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact107 : ¬(R0Space Prop) :=
  propLogic18 _ _ _ Shared01.fact122 Shared01.fact117 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact108 : ¬(RegularSpace Prop) :=
  propLogic11 _ _ fact107 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
private theorem fact109 : ¬(CompletelyRegularSpace Prop) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
private theorem fact110 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h192 : Nonempty Prop := condition93
  have _h193 : Nonempty Prop := condition93
  propLogic36 _ _ fact109 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact112 : ¬(T2Space (Prop × Prop)) :=
  have _h197 : Nonempty Prop := condition93
  have _h198 : Nonempty Prop := condition93
  propLogic36 _ _ Shared01.fact118 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact113 : CompactSpace (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact106 Shared01.fact106 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact114 : PreconnectedSpace (Prop × Prop) :=
  propLogic148 _ _ Shared01.fact109 Shared01.fact109 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h205 : Nonempty Prop := condition93
  have _h206 : Nonempty Prop := condition93
  propLogic36 _ _ Shared01.fact119 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nontrivial Prop := by
  have h209 : Nontrivial Prop := inferInstance
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty Unit := by
  have h211 : Nonempty Unit := inferInstance
  exact h211
private theorem fact118 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h210 : Nontrivial Prop := condition116
  have _h212 : Nonempty Unit := condition117
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact102 Shared02.fact72 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact119 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h215 : Nontrivial Prop := condition116
  have _h216 : Nonempty Unit := condition117
  propLogic129 _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact114 Shared02.fact84 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact120 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h219 : Nontrivial Prop := condition116
  have _h220 : Nonempty Unit := condition117
  propLogic129 _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact112 Shared02.fact81 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact121 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h223 : Nontrivial Prop := condition116
  have _h224 : Nonempty Unit := condition117
  propLogic95 _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact103 Shared02.fact73 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact122 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h227 : Nontrivial Prop := condition116
  have _h228 : Nonempty Unit := condition117
  propLogic129 _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact123 Shared02.fact96 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact123 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h231 : Nontrivial Prop := condition116
  have _h232 : Nonempty Unit := condition117
  propLogic95 _ _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact107 Shared02.fact77 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact124 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h235 : Nontrivial Prop := condition116
  have _h236 : Nonempty Unit := condition117
  propLogic96 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact109 Shared02.fact97 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact125 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic56 _ _ _ Shared01.fact122 Shared02.fact93 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact126 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ Shared01.fact117 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact127 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic29 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact128 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h246 : Nonempty Prop := condition93
  have _h247 : Nonempty Unit := condition117
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact129 : ¬(TotallySeparatedSpace Prop) :=
  propLogic11 _ _ Shared01.fact118 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact130 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ fact129 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact131 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ fact128 fact130 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact132 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ Shared01.fact113 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact133 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic51 _ _ _ fact128 fact132 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact134 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic84 _ _ _ Shared01.fact115 Shared02.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact135 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ Shared01.fact120 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact136 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h263 : Nontrivial Prop := condition116
  have _h264 : Nonempty Unit := condition117
  propLogic63 _ _ _ _ Shared01.fact109 Shared02.fact97 Shared01.fact116 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact137 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic11 _ _ fact135 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact138 : SecondCountableTopology Prop :=
  propLogic1 _ _ Shared01.fact105 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact139 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic130 _ _ _ _ _ _ _ fact138 Shared02.fact90 Shared01.fact121 Shared01.fact113 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact140 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ fact109 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact142 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ Shared01.fact118 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact143 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic56 _ _ _ Shared01.fact106 Shared02.fact76 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact144 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ Shared01.fact119 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact145 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic56 _ _ _ Shared01.fact105 Shared02.fact83 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
private theorem fact146 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h286 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h285 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact146 h286
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h287 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h284 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic11 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) fact147 h287
  exact h284
private theorem fact149 : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
private theorem fact150 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.homogeneous
private theorem fact151 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h290 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h289 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic15 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact150 fact151 h290
  exact h289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := by
  have h291 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h288 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := propLogic16 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact149 fact152 h291
  exact h288
private theorem fact154 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.compactOpen
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h293 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h292 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact151 fact146 h293
  exact h292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h295 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h294 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic11 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact155 h295
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h297 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h296 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact150 h297
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h299 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h298 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact150 h299
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h302 : (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h301 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) fact146 h302
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h303 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h300 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := propLogic44 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact152 fact159 h303
  exact h300
private theorem fact161 : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := by
  have h306 : (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h305 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (T0Space TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact161 h306
  exact h305
private theorem fact163 : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h309 : (Finite TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h308 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := propLogic11 (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact163 h309
  exact h308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h310 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h307 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) fact151 fact164 h310
  exact h307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h311 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : T0Space TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h304 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic111 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact151 fact162 fact165 h311
  exact h304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h313 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h312 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic78 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) fact149 fact165 h313
  exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h315 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h314 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact155 h315
  exact h314
private theorem fact169 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h317 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T2Space TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T2Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h316 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := propLogic39 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) fact169 fact159 h317
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h320 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h319 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic1 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact169 h320
  exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h321 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h318 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic0 (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact171 h321
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h323 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h322 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) fact170 h323
  exact h322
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
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact84, fact86, fact88, fact89, fact90, fact91, fact95, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact106, fact111, fact97, fact112, fact113, fact114, fact115, fact94, fact85⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact84) (dec_true fact86) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact106) (dec_false fact111) (dec_false fact97) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact94) (dec_true fact85)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact96, realises46⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact127, fact131, fact133, fact134, fact135, fact136, fact137, fact139, fact141, fact126, fact142, fact143, fact128, fact144, fact132, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_false fact124) (dec_false fact127) (dec_false fact131) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact126) (dec_false fact142) (dec_true fact143) (dec_false fact128) (dec_false fact144) (dec_false fact132) (dec_true fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact125, realises69⟩
-- 00110110011100001001000: sparse-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (T1Space TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(Finite TopologyByExample.Spaces.SparseGapGrid.X)) := ⟨fact148, fact147, fact153, fact151, fact146, fact154, fact150, fact155, fact156, fact152, fact157, fact158, fact160, fact166, fact167, fact168, fact161, fact170, fact163, fact172, fact173, fact165, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.Spaces.SparseGapGrid.X) = (fun i ↦ (593516 : Nat).testBit i.val) :=
  Core.mk_realises 593516 (dec_false fact148) (dec_false fact147) (dec_true fact153) (dec_true fact151) (dec_false fact146) (dec_true fact154) (dec_true fact150) (dec_false fact155) (dec_false fact156) (dec_true fact152) (dec_true fact157) (dec_true fact158) (dec_false fact160) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact161) (dec_false fact170) (dec_false fact163) (dec_true fact172) (dec_false fact173) (dec_false fact165) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593516 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact162, realises84⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
