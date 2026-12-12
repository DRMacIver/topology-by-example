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
private theorem fact0 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem fact1 : Finite Prop := inferInstance
private theorem fact2 : Finite (Prop × Prop) :=
  propLogic133 _ _ fact1 fact1 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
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
  propLogic133 _ _ fact9 fact9 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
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
  propLogic34 _ _ _ fact10 fact16 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem fact18 : T0Space (Prop × Prop) :=
  propLogic133 _ _ fact8 fact8 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact19 : ¬(T1Space (Prop × Prop)) :=
  have _h31 : Nonempty Prop := condition15
  have _h32 : Nonempty Prop := condition15
  propLogic132 _ _ fact11 («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem fact20 : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogic16 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem fact21 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogic120 _ _ _ _ fact5 fact18 fact16 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact22 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact23 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
private theorem fact24 : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic133 _ _ fact23 fact23 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem fact25 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem fact26 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem fact27 : PreconnectedSpace (Prop × Prop) :=
  propLogic133 _ _ fact26 fact26 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic42 _ _ _ fact27 fact17 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Prop × Prop)))
private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic120 _ _ _ _ fact5 fact18 fact16 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact31 : Countable Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact32 : Countable (Prop × Prop) :=
  propLogic133 _ _ fact31 fact31 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic105 _ _ _ fact32 fact16 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact34 : ¬(T2Space (Prop × Prop)) :=
  have _h59 : Nonempty Prop := condition15
  have _h60 : Nonempty Prop := condition15
  propLogic132 _ _ fact12 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic16 _ _ _ fact18 fact34 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop × Prop)))
private theorem fact36 : CompactSpace Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact37 : CompactSpace (Prop × Prop) :=
  propLogic133 _ _ fact36 fact36 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact38 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h68 : Nonempty Prop := condition15
  have _h69 : Nonempty Prop := condition15
  propLogic132 _ _ fact13 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem fact39 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic34 _ _ _ fact9 fact14 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic16 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact47 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact49 : ¬(R0Space Prop) :=
  propLogic45 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact50 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic21 _ _ _ fact43 fact49 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (Prop)))
private theorem fact51 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic16 _ _ _ fact8 fact12 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
private theorem fact52 : ¬(Subsingleton Prop) :=
  have _h97 : Nonempty Prop := condition15
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
private theorem fact53 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic121 _ _ _ fact39 fact52 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic105 _ _ _ fact31 fact14 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.FourPointCrown := by
  have h105 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.SierpinskiCube := by
  have h107 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h107
private theorem fact58 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h106 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h108 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic54 _ _ _ Shared03.fact64 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact59 : Finite (sp0) :=
  propLogic27 _ _ _ Shared03.fact47 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact60 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact61 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact62 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h117 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h118 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic56 _ _ _ Shared02.fact72 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact63 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact64 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact65 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact65 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact66 : ¬(DiscreteTopology (sp0)) :=
  have _h128 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic85 _ _ Shared03.fact57 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact67 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic34 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact68 : T0Space (sp0) :=
  propLogic27 _ _ _ Shared03.fact61 Shared02.fact78 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact69 : ¬(T1Space (sp0)) :=
  have _h135 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h136 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic65 _ _ _ Shared03.fact54 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact70 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact71 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact72 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact67 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact73 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact58 Shared02.fact77 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact74 : PreconnectedSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact50 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact75 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic42 _ _ _ fact74 fact67 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (sp0)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h150 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h151 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic54 _ _ _ Shared03.fact59 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact77 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact78 : Countable (sp0) :=
  propLogic27 _ _ _ Shared03.fact51 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic105 _ _ _ fact78 fact66 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact80 : ¬(T2Space (sp0)) :=
  have _h161 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h162 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic65 _ _ _ Shared03.fact55 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact81 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact68 fact80 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact82 : CompactSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact48 Shared02.fact74 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h168 : Nonempty TopologyByExample.FourPointCrown := condition56
  have _h169 : Nonempty TopologyByExample.SierpinskiCube := condition57
  propLogic65 _ _ _ Shared03.fact56 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nontrivial Prop := by
  have h172 : Nontrivial Prop := inferInstance
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty Unit := by
  have h174 : Nonempty Unit := inferInstance
  exact h174
private theorem fact86 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h173 : Nontrivial Prop := condition84
  have _h175 : Nonempty Unit := condition85
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact26 Shared00.fact66 fact39 Shared00.fact41 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact87 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h178 : Nontrivial Prop := condition84
  have _h179 : Nonempty Unit := condition85
  propLogic117 _ _ _ _ _ fact26 Shared00.fact66 fact40 Shared00.fact53 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact88 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h182 : Nontrivial Prop := condition84
  have _h183 : Nonempty Unit := condition85
  propLogic117 _ _ _ _ _ fact26 Shared00.fact66 fact41 Shared00.fact50 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact89 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h186 : Nontrivial Prop := condition84
  have _h187 : Nonempty Unit := condition85
  propLogic86 _ _ _ _ _ fact26 Shared00.fact66 fact42 Shared00.fact42 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact90 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h190 : Nontrivial Prop := condition84
  have _h191 : Nonempty Unit := condition85
  propLogic117 _ _ _ _ _ fact26 Shared00.fact66 fact43 Shared00.fact65 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h194 : Nontrivial Prop := condition84
  have _h195 : Nonempty Unit := condition85
  propLogic86 _ _ _ _ _ fact26 Shared00.fact66 fact44 Shared00.fact46 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h198 : Nontrivial Prop := condition84
  have _h199 : Nonempty Unit := condition85
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact26 Shared00.fact66 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact93 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact8 Shared00.fact62 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact94 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact11 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic16 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact96 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h209 : Nonempty Prop := condition15
  have _h210 : Nonempty Unit := condition85
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact97 : ¬(TotallySeparatedSpace Prop) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact98 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact97 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact99 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic62 _ _ _ fact96 fact98 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact100 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact14 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact101 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic50 _ _ _ fact96 fact100 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact102 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic27 _ _ _ fact23 Shared00.fact54 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact103 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact50 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact104 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h226 : Nontrivial Prop := condition84
  have _h227 : Nonempty Unit := condition85
  propLogic64 _ _ _ _ fact26 Shared00.fact66 fact53 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact105 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact106 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic118 _ _ _ _ _ _ _ fact106 Shared00.fact59 fact9 fact14 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact108 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact12 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic16 _ _ _ fact93 fact108 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := ((Prop) ⊕ (Unit))))
private theorem fact110 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact36 Shared00.fact45 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact13 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact112 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact1 Shared00.fact52 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact0, fact3, fact4, fact5, fact6, fact7, fact17, fact20, fact21, fact22, fact24, fact28, fact29, fact30, fact33, fact35, fact19, fact34, fact37, fact27, fact38, fact16, fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact0) (dec_true fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_true fact7) (dec_false fact17) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact24) (dec_false fact28) (dec_true fact29) (dec_false fact30) (dec_false fact33) (dec_false fact35) (dec_false fact19) (dec_false fact34) (dec_true fact37) (dec_true fact27) (dec_false fact38) (dec_false fact16) (dec_true fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, fact18, realises46⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact23, fact50, fact53, fact54, fact55, fact51, fact11, fact12, fact36, fact26, fact13, fact14, fact1⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact23) (dec_false fact50) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact51) (dec_false fact11) (dec_false fact12) (dec_true fact36) (dec_true fact26) (dec_false fact13) (dec_false fact14) (dec_true fact1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, fact8, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact58, fact60, fact61, fact62, fact63, fact64, fact67, fact70, fact71, fact72, fact73, fact75, fact76, fact77, fact79, fact81, fact69, fact80, fact82, fact74, fact83, fact66, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact58) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_true fact63) (dec_true fact64) (dec_false fact67) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact69) (dec_false fact80) (dec_true fact82) (dec_true fact74) (dec_false fact83) (dec_false fact66) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact68, realises65⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact95, fact99, fact101, fact102, fact103, fact104, fact105, fact107, fact109, fact94, fact108, fact110, fact96, fact111, fact100, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_false fact95) (dec_false fact99) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact94) (dec_false fact108) (dec_true fact110) (dec_false fact96) (dec_false fact111) (dec_false fact100) (dec_true fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact93, realises69⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
