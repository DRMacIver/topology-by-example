/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
private noncomputable abbrev sp0 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem fact1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact3 : CompactSpace (sp0) := TopologyByExample.Sphere.compactSpace
private theorem fact4 : TopologicalSpace.MetrizableSpace (sp0) := TopologyByExample.Sphere.metrizableSpace
private theorem fact5 : T2Space (sp0) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact6 : TopologyByExample.BihomogeneousSpace (sp0) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem fact7 : TopologyByExample.HomogeneousSpace (sp0) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact8 : ¬(Finite (sp0)) := TopologyByExample.Sphere.not_finite
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic144 _ _ _ _ _ fact3 fact5 fact7 fact8 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (sp0)))
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic10 _ _ _ fact6 fact1 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic6 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact12 : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact13 : TopologyByExample.CWComplexSpace (sp0) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact14 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic41 _ _ _ fact13 fact3 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (sp0)))
private theorem fact15 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem fact16 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact17 : ¬(DiscreteTopology (sp0)) :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ _ fact14 fact15 fact17 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (sp0)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp0)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := TopologyByExample.HomeoGroups.sphere_slh
private theorem fact21 : TopologyByExample.OpenOrbitsSpace (sp0) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem fact24 : T1Space (sp0) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp0)))
private theorem fact25 : TopologyByExample.PathPreconnectedSpace (sp0) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem fact26 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact27 : T0Space (sp0) :=
  propLogic41 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (sp0)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact29 : Finite Prop := inferInstance
private theorem fact30 : Finite (Prop × Prop) :=
  propLogic134 _ _ fact29 fact29 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact31 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact32 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact34 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop × Prop)))
private theorem fact36 : T0Space Prop := inferInstance
private theorem fact37 : TopologyByExample.ScatteredSpace Prop :=
  propLogic6 _ _ _ fact29 fact36 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
private theorem fact38 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic134 _ _ fact37 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact39 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem fact40 : ¬(T2Space Prop) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact41 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
private theorem fact42 : ¬(DiscreteTopology Prop) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty Prop := by
  have h51 : Nonempty Prop := inferInstance
  exact h51
private theorem fact44 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h52 : Nonempty Prop := condition43
  propLogic11 _ _ fact42 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic40 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact46 : T0Space (Prop × Prop) :=
  propLogic134 _ _ fact36 fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact47 : ¬(T1Space (Prop × Prop)) :=
  have _h59 : Nonempty Prop := condition43
  have _h60 : Nonempty Prop := condition43
  propLogic45 _ _ fact39 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic10 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic122 _ _ _ _ fact33 fact46 fact44 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
private theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic134 _ _ fact51 fact51 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic18 _ _ _ fact38 fact44 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact54 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic122 _ _ _ _ fact33 fact46 fact44 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact56 : Countable Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact57 : Countable (Prop × Prop) :=
  propLogic134 _ _ fact56 fact56 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic102 _ _ _ fact57 fact44 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact59 : ¬(R0Space Prop) :=
  propLogic1 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact60 : ¬(RegularSpace Prop) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
private theorem fact61 : ¬(CompletelyRegularSpace Prop) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
private theorem fact62 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h89 : Nonempty Prop := condition43
  have _h90 : Nonempty Prop := condition43
  propLogic45 _ _ fact61 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact64 : ¬(T2Space (Prop × Prop)) :=
  have _h94 : Nonempty Prop := condition43
  have _h95 : Nonempty Prop := condition43
  propLogic45 _ _ fact40 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact65 : CompactSpace Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact66 : CompactSpace (Prop × Prop) :=
  propLogic134 _ _ fact65 fact65 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact67 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem fact68 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem fact69 : PreconnectedSpace (Prop × Prop) :=
  propLogic134 _ _ fact68 fact68 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h106 : Nonempty Prop := condition43
  have _h107 : Nonempty Prop := condition43
  propLogic45 _ _ fact41 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact71 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact72 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact73 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact74 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact75 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact76 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact77 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic5 _ _ _ _ fact65 fact36 fact39 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
private theorem fact78 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Prop)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic10 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic10 _ _ _ fact36 fact40 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
private theorem fact83 : ¬(Subsingleton Prop) :=
  have _h133 : Nonempty Prop := condition43
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
private theorem fact84 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic123 _ _ _ fact71 fact83 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact85 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact86 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic100 _ _ _ fact86 fact77 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nontrivial Prop := by
  have h143 : Nontrivial Prop := inferInstance
  exact h143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition89 : Nonempty Unit := by
  have h145 : Nonempty Unit := inferInstance
  exact h145
private theorem fact90 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h144 : Nontrivial Prop := condition88
  have _h146 : Nonempty Unit := condition89
  propLogic145 _ _ _ _ _ _ _ _ _ _ _ fact68 Shared00.fact47 fact71 Shared00.fact22 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact91 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h149 : Nontrivial Prop := condition88
  have _h150 : Nonempty Unit := condition89
  propLogic119 _ _ _ _ _ fact68 Shared00.fact47 fact72 Shared00.fact34 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact92 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h153 : Nontrivial Prop := condition88
  have _h154 : Nonempty Unit := condition89
  propLogic119 _ _ _ _ _ fact68 Shared00.fact47 fact73 Shared00.fact31 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact93 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h157 : Nontrivial Prop := condition88
  have _h158 : Nonempty Unit := condition89
  propLogic23 _ _ _ _ _ fact68 Shared00.fact47 fact74 Shared00.fact23 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact94 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h161 : Nontrivial Prop := condition88
  have _h162 : Nonempty Unit := condition89
  propLogic119 _ _ _ _ _ fact68 Shared00.fact47 fact75 Shared00.fact46 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact95 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h165 : Nontrivial Prop := condition88
  have _h166 : Nonempty Unit := condition89
  propLogic23 _ _ _ _ _ fact68 Shared00.fact47 fact76 Shared00.fact27 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h169 : Nontrivial Prop := condition88
  have _h170 : Nonempty Unit := condition89
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact68 Shared00.fact47 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact97 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic27 _ _ _ fact36 Shared00.fact43 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact98 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact39 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic10 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact100 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h180 : Nonempty Prop := condition43
  have _h181 : Nonempty Unit := condition89
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact101 : ¬(TotallySeparatedSpace Prop) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact102 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact101 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact103 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic64 _ _ _ fact100 fact102 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact104 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact42 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact105 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic54 _ _ _ fact100 fact104 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact106 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic78 _ _ _ fact51 Shared00.fact35 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact107 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact77 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact108 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h197 : Nontrivial Prop := condition88
  have _h198 : Nonempty Unit := condition89
  propLogic65 _ _ _ _ fact68 Shared00.fact47 fact84 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact109 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact110 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic120 _ _ _ _ _ _ _ fact86 Shared00.fact40 fact37 fact42 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact111 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact61 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact113 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact40 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact114 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic27 _ _ _ fact65 Shared00.fact26 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic66 _ _ _ fact41 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact116 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic27 _ _ _ fact29 Shared00.fact33 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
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
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact28, fact31, fact32, fact33, fact34, fact35, fact45, fact48, fact49, fact50, fact52, fact53, fact54, fact55, fact58, fact63, fact47, fact64, fact66, fact69, fact70, fact44, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact28) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact58) (dec_false fact63) (dec_false fact47) (dec_false fact64) (dec_true fact66) (dec_true fact69) (dec_false fact70) (dec_false fact44) (dec_true fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact46, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact71, fact72, fact73, fact74, fact75, fact76, fact78, fact79, fact80, fact81, fact51, fact77, fact84, fact85, fact87, fact82, fact39, fact40, fact65, fact68, fact41, fact42, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact51) (dec_false fact77) (dec_true fact84) (dec_false fact85) (dec_false fact87) (dec_false fact82) (dec_false fact39) (dec_false fact40) (dec_true fact65) (dec_true fact68) (dec_false fact41) (dec_false fact42) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, fact36, realises54⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact99, fact103, fact105, fact106, fact107, fact108, fact109, fact110, fact112, fact98, fact113, fact114, fact100, fact115, fact104, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact99) (dec_false fact103) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_false fact98) (dec_false fact113) (dec_true fact114) (dec_false fact100) (dec_false fact115) (dec_false fact104) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact97, realises69⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
