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
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
private noncomputable abbrev sp1 := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact1 : Finite Prop := inferInstance
private theorem fact2 : Finite (Prop × Prop) :=
  propLogic134 _ _ fact1 fact1 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem fact4 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop × Prop)))
private theorem fact5 : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact6 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop × Prop)))
private theorem fact8 : T0Space Prop := inferInstance
private theorem fact9 : TopologyByExample.ScatteredSpace Prop :=
  propLogic5 _ _ _ fact1 fact8 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
private theorem fact10 : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic134 _ _ fact9 fact9 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact11 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem fact12 : ¬(T2Space Prop) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact13 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
private theorem fact14 : ¬(DiscreteTopology Prop) :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty Prop := by
  have h23 : Nonempty Prop := inferInstance
  exact h23
private theorem fact16 : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h24 : Nonempty Prop := condition15
  propLogic10 _ _ fact14 («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic40 _ _ _ fact10 fact16 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact18 : T0Space (Prop × Prop) :=
  propLogic134 _ _ fact8 fact8 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact19 : ¬(T1Space (Prop × Prop)) :=
  have _h31 : Nonempty Prop := condition15
  have _h32 : Nonempty Prop := condition15
  propLogic133 _ _ fact11 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact20 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic16 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact21 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic103 _ _ _ _ fact5 fact18 fact16 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact22 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact23 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
private theorem fact24 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic134 _ _ fact23 fact23 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact25 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic6 _ _ _ fact10 fact16 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact26 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact27 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic103 _ _ _ _ fact5 fact18 fact16 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact28 : Countable Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact29 : Countable (Prop × Prop) :=
  propLogic134 _ _ fact28 fact28 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic104 _ _ _ fact29 fact16 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact31 : ¬(R0Space Prop) :=
  propLogic43 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact32 : ¬(RegularSpace Prop) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
private theorem fact33 : ¬(CompletelyRegularSpace Prop) :=
  propLogic8 _ _ fact32 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
private theorem fact34 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h61 : Nonempty Prop := condition15
  have _h62 : Nonempty Prop := condition15
  propLogic133 _ _ fact33 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic8 _ _ fact34 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact36 : ¬(T2Space (Prop × Prop)) :=
  have _h66 : Nonempty Prop := condition15
  have _h67 : Nonempty Prop := condition15
  propLogic133 _ _ fact12 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact37 : CompactSpace Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact38 : CompactSpace (Prop × Prop) :=
  propLogic134 _ _ fact37 fact37 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem fact40 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem fact41 : PreconnectedSpace (Prop × Prop) :=
  propLogic134 _ _ fact40 fact40 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact42 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h78 : Nonempty Prop := condition15
  have _h79 : Nonempty Prop := condition15
  propLogic133 _ _ fact13 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact43 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact44 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact45 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact46 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact47 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact48 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact49 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic24 _ _ _ _ fact37 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic8 _ _ fact49 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Prop)))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic16 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact52 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic16 _ _ _ fact8 fact12 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
private theorem fact55 : ¬(Subsingleton Prop) :=
  have _h105 : Nonempty Prop := condition15
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
private theorem fact56 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic122 _ _ _ fact43 fact55 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact57 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact58 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic48 _ _ _ fact58 fact49 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty TopologyByExample.FourPointCrown := by
  have h115 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition61 : Nonempty TopologyByExample.SierpinskiCube := by
  have h117 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h117
private theorem fact62 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h116 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h118 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic57 _ _ _ Shared02.fact80 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact63 : Finite (sp0) :=
  propLogic77 _ _ _ Shared02.fact63 Shared00.fact123 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact64 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact65 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h127 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h128 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic49 _ _ _ Shared00.fact122 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact67 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact68 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact69 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic77 _ _ _ Shared02.fact81 Shared00.fact139 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact70 : ¬(DiscreteTopology (sp0)) :=
  have _h138 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic85 _ _ Shared02.fact76 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic40 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact72 : T0Space (sp0) :=
  propLogic77 _ _ _ Shared02.fact66 Shared00.fact137 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact73 : ¬(T1Space (sp0)) :=
  have _h145 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h146 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared02.fact67 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic77 _ _ _ Shared02.fact77 Shared00.fact132 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic6 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp0)))
private theorem fact79 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h158 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h159 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic57 _ _ _ Shared02.fact78 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact81 : Countable TopologyByExample.FourPointCrown :=
  propLogic4 _ _ Shared02.fact63 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact82 : Countable (sp0) :=
  propLogic77 _ _ _ fact81 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic104 _ _ _ fact82 fact70 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact84 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h171 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h172 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared02.fact70 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact85 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact86 : ¬(T2Space (sp0)) :=
  have _h176 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h177 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared02.fact74 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact87 : CompactSpace (sp0) :=
  propLogic77 _ _ _ Shared02.fact64 Shared00.fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact88 : PreconnectedSpace (sp0) :=
  propLogic77 _ _ _ Shared02.fact71 Shared00.fact126 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h184 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h185 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared02.fact75 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic69 _ _ _ Shared02.fact53 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h190 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty Bool := by
  have h193 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h193
  have h192 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h193
    exact (inferInstance))
  exact h192
private theorem fact93 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h191 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h194 : Nonempty Bool := condition92
  propLogic115 _ _ _ _ _ Shared00.fact126 Shared02.fact61 Shared00.fact128 Shared02.fact44 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact94 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h197 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h198 : Nonempty Bool := condition92
  propLogic115 _ _ _ _ _ Shared00.fact126 Shared02.fact61 Shared00.fact129 Shared02.fact45 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact122 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact96 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h203 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h204 : Nonempty Bool := condition92
  propLogic115 _ _ _ _ _ Shared00.fact126 Shared02.fact61 Shared00.fact140 Shared02.fact60 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact97 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h207 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h208 : Nonempty Bool := condition92
  propLogic116 _ _ _ _ _ Shared00.fact126 Shared02.fact61 Shared00.fact125 Shared02.fact39 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h211 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h212 : Nonempty Bool := condition92
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact126 Shared02.fact61 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact99 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact137 Shared02.fact57 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact100 : ¬(T1Space (sp1)) :=
  propLogic73 _ _ _ Shared00.fact134 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact102 : ¬(PreconnectedSpace (sp1)) :=
  have _h222 : Nonempty TopologyByExample.SierpinskiCube := condition61
  have _h223 : Nonempty Bool := condition92
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact103 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ Shared00.fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact104 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic73 _ _ _ fact103 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact105 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic63 _ _ _ fact102 fact104 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact106 : ¬(DiscreteTopology (sp1)) :=
  propLogic73 _ _ _ Shared00.fact131 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic56 _ _ _ fact102 fact106 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact108 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic13 _ _ _ Shared00.fact132 Shared02.fact47 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact109 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic73 _ _ _ Shared00.fact138 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact110 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h239 : Nontrivial TopologyByExample.SierpinskiCube := condition91
  have _h240 : Nonempty Bool := condition92
  propLogic64 _ _ _ _ Shared00.fact126 Shared02.fact61 Shared00.fact133 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact111 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact112 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared00.fact123 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact113 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic118 _ _ _ _ _ _ _ fact112 Shared02.fact55 Shared00.fact139 Shared00.fact131 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact114 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic43 _ _ _ Shared00.fact137 Shared00.fact134 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact115 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact116 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic8 _ _ fact115 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact117 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic73 _ _ _ fact116 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact117 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact119 : ¬(T2Space (sp1)) :=
  propLogic73 _ _ _ Shared00.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact120 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared00.fact124 Shared02.fact37 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic73 _ _ _ Shared00.fact136 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact122 : Finite (sp1) :=
  propLogic70 _ _ _ Shared00.fact123 Shared02.fact36 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nontrivial Prop := by
  have h267 : Nontrivial Prop := inferInstance
  exact h267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty Unit := by
  have h269 : Nonempty Unit := inferInstance
  exact h269
private theorem fact125 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h268 : Nontrivial Prop := condition123
  have _h270 : Nonempty Unit := condition124
  propLogic148 _ _ _ _ _ _ _ _ _ _ _ fact40 Shared00.fact66 fact43 Shared00.fact41 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact126 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h273 : Nontrivial Prop := condition123
  have _h274 : Nonempty Unit := condition124
  propLogic119 _ _ _ _ _ fact40 Shared00.fact66 fact44 Shared00.fact53 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact127 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h277 : Nontrivial Prop := condition123
  have _h278 : Nonempty Unit := condition124
  propLogic119 _ _ _ _ _ fact40 Shared00.fact66 fact45 Shared00.fact50 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact128 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h281 : Nontrivial Prop := condition123
  have _h282 : Nonempty Unit := condition124
  propLogic50 _ _ _ _ _ fact40 Shared00.fact66 fact46 Shared00.fact42 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact129 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h285 : Nontrivial Prop := condition123
  have _h286 : Nonempty Unit := condition124
  propLogic119 _ _ _ _ _ fact40 Shared00.fact66 fact47 Shared00.fact65 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact130 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h289 : Nontrivial Prop := condition123
  have _h290 : Nonempty Unit := condition124
  propLogic50 _ _ _ _ _ fact40 Shared00.fact66 fact48 Shared00.fact46 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact131 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h293 : Nontrivial Prop := condition123
  have _h294 : Nonempty Unit := condition124
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ fact40 Shared00.fact66 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact132 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ fact8 Shared00.fact62 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact133 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact11 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact134 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic16 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact135 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h304 : Nonempty Prop := condition15
  have _h305 : Nonempty Unit := condition124
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact136 : ¬(TotallySeparatedSpace Prop) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact137 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact136 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact138 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic63 _ _ _ fact135 fact137 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact139 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact14 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact140 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic56 _ _ _ fact135 fact139 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact141 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic77 _ _ _ fact23 Shared00.fact54 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact142 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact49 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact143 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h321 : Nontrivial Prop := condition123
  have _h322 : Nonempty Unit := condition124
  propLogic64 _ _ _ _ fact40 Shared00.fact66 fact56 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact144 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact145 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic120 _ _ _ _ _ _ _ fact58 Shared00.fact59 fact9 fact14 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact146 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact33 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic8 _ _ fact146 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact148 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact12 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact149 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ fact37 Shared00.fact45 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact150 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact13 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact151 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ fact1 Shared00.fact52 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact0, fact3, fact4, fact5, fact6, fact7, fact17, fact20, fact21, fact22, fact24, fact25, fact26, fact27, fact30, fact35, fact19, fact36, fact38, fact41, fact42, fact16, fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact0) (dec_true fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_true fact7) (dec_false fact17) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_true fact26) (dec_false fact27) (dec_false fact30) (dec_false fact35) (dec_false fact19) (dec_false fact36) (dec_true fact38) (dec_true fact41) (dec_false fact42) (dec_false fact16) (dec_true fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact18, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact43, fact44, fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact53, fact23, fact49, fact56, fact57, fact59, fact54, fact11, fact12, fact37, fact40, fact13, fact14, fact1⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact23) (dec_false fact49) (dec_true fact56) (dec_false fact57) (dec_false fact59) (dec_false fact54) (dec_false fact11) (dec_false fact12) (dec_true fact37) (dec_true fact40) (dec_false fact13) (dec_false fact14) (dec_true fact1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, fact8, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact62, fact64, fact65, fact66, fact67, fact68, fact71, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact83, fact85, fact73, fact86, fact87, fact88, fact89, fact70, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact62) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_true fact67) (dec_true fact68) (dec_false fact71) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact83) (dec_false fact85) (dec_false fact73) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact70) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact72, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact101, fact105, fact107, fact108, fact109, fact110, fact111, fact113, fact118, fact100, fact119, fact120, fact102, fact121, fact106, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact90) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact101) (dec_false fact105) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact113) (dec_false fact118) (dec_false fact100) (dec_false fact119) (dec_true fact120) (dec_false fact102) (dec_false fact121) (dec_false fact106) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact99, realises66⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact134, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact147, fact133, fact148, fact149, fact135, fact150, fact139, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_false fact134) (dec_false fact138) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact133) (dec_false fact148) (dec_true fact149) (dec_false fact135) (dec_false fact150) (dec_false fact139) (dec_true fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact132, realises69⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
