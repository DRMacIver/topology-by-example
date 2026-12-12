/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
private theorem fact25 : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic6 _ _ _ fact10 fact16 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact26 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem fact27 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogic120 _ _ _ _ fact5 fact18 fact16 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem fact28 : Countable Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
private theorem fact29 : Countable (Prop × Prop) :=
  propLogic133 _ _ fact28 fact28 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact30 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogic105 _ _ _ fact29 fact16 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop × Prop)) (h2 := h2))
private theorem fact31 : ¬(R0Space Prop) :=
  propLogic39 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
private theorem fact32 : ¬(RegularSpace Prop) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
private theorem fact33 : ¬(CompletelyRegularSpace Prop) :=
  propLogic8 _ _ fact32 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
private theorem fact34 : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h61 : Nonempty Prop := condition15
  have _h62 : Nonempty Prop := condition15
  propLogic132 _ _ fact33 («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogic8 _ _ fact34 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem fact36 : ¬(T2Space (Prop × Prop)) :=
  have _h66 : Nonempty Prop := condition15
  have _h67 : Nonempty Prop := condition15
  propLogic132 _ _ fact12 («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact37 : CompactSpace Prop :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
private theorem fact38 : CompactSpace (Prop × Prop) :=
  propLogic133 _ _ fact37 fact37 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
private theorem fact40 : PreconnectedSpace Prop :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
private theorem fact41 : PreconnectedSpace (Prop × Prop) :=
  propLogic133 _ _ fact40 fact40 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem fact42 : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h78 : Nonempty Prop := condition15
  have _h79 : Nonempty Prop := condition15
  propLogic132 _ _ fact13 («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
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
  propLogic40 _ _ _ _ fact37 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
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
  propLogic121 _ _ _ fact43 fact55 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact57 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact58 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic98 _ _ _ fact58 fact49 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Prop)))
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
  propLogic54 _ _ _ Shared03.fact47 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact63 : Finite (sp0) :=
  propLogic27 _ _ _ Shared03.fact30 Shared03.fact104 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact64 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact65 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h127 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h128 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic56 _ _ _ Shared03.fact103 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact67 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact68 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact69 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact48 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact70 : ¬(DiscreteTopology (sp0)) :=
  have _h138 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic85 _ _ Shared03.fact43 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic34 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact72 : T0Space (sp0) :=
  propLogic27 _ _ _ Shared03.fact33 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact73 : ¬(T1Space (sp0)) :=
  have _h145 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h146 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared03.fact34 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact44 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic6 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp0)))
private theorem fact79 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h158 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h159 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic54 _ _ _ Shared03.fact45 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact81 : Countable TopologyByExample.FourPointCrown :=
  propLogic4 _ _ Shared03.fact30 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact82 : Countable (sp0) :=
  propLogic27 _ _ _ fact81 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic105 _ _ _ fact82 fact70 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact84 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h171 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h172 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared03.fact37 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact85 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact86 : ¬(T2Space (sp0)) :=
  have _h176 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h177 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared03.fact41 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact87 : CompactSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact31 Shared03.fact105 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact88 : PreconnectedSpace (sp0) :=
  propLogic27 _ _ _ Shared03.fact38 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h184 : Nonempty TopologyByExample.FourPointCrown := condition60
  have _h185 : Nonempty TopologyByExample.SierpinskiCube := condition61
  propLogic65 _ _ _ Shared03.fact42 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nontrivial Prop := by
  have h188 : Nontrivial Prop := inferInstance
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty Unit := by
  have h190 : Nonempty Unit := inferInstance
  exact h190
private theorem fact92 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h189 : Nontrivial Prop := condition90
  have _h191 : Nonempty Unit := condition91
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact40 Shared00.fact83 fact43 Shared00.fact58 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact93 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h194 : Nontrivial Prop := condition90
  have _h195 : Nonempty Unit := condition91
  propLogic117 _ _ _ _ _ fact40 Shared00.fact83 fact44 Shared00.fact70 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact94 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h198 : Nontrivial Prop := condition90
  have _h199 : Nonempty Unit := condition91
  propLogic117 _ _ _ _ _ fact40 Shared00.fact83 fact45 Shared00.fact67 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact95 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h202 : Nontrivial Prop := condition90
  have _h203 : Nonempty Unit := condition91
  propLogic86 _ _ _ _ _ fact40 Shared00.fact83 fact46 Shared00.fact59 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact96 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h206 : Nontrivial Prop := condition90
  have _h207 : Nonempty Unit := condition91
  propLogic117 _ _ _ _ _ fact40 Shared00.fact83 fact47 Shared00.fact82 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact97 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h210 : Nontrivial Prop := condition90
  have _h211 : Nonempty Unit := condition91
  propLogic86 _ _ _ _ _ fact40 Shared00.fact83 fact48 Shared00.fact63 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h214 : Nontrivial Prop := condition90
  have _h215 : Nonempty Unit := condition91
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact40 Shared00.fact83 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact99 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact8 Shared00.fact79 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact100 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact11 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic16 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact102 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h225 : Nonempty Prop := condition15
  have _h226 : Nonempty Unit := condition91
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact103 : ¬(TotallySeparatedSpace Prop) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact104 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact103 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact105 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic62 _ _ _ fact102 fact104 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact106 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact14 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact107 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic50 _ _ _ fact102 fact106 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact108 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic27 _ _ _ fact23 Shared00.fact71 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact109 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact49 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact110 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h242 : Nontrivial Prop := condition90
  have _h243 : Nonempty Unit := condition91
  propLogic64 _ _ _ _ fact40 Shared00.fact83 fact56 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact111 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic7 _ _ fact109 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic118 _ _ _ _ _ _ _ fact58 Shared00.fact76 fact9 fact14 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact113 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact33 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact115 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact12 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact116 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact37 Shared00.fact62 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact117 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic65 _ _ _ fact13 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact118 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic57 _ _ _ fact1 Shared00.fact69 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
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
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact101, fact105, fact107, fact108, fact109, fact110, fact111, fact112, fact114, fact100, fact115, fact116, fact102, fact117, fact106, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact101) (dec_false fact105) (dec_false fact107) (dec_true fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact114) (dec_false fact100) (dec_false fact115) (dec_true fact116) (dec_false fact102) (dec_false fact117) (dec_false fact106) (dec_true fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact99, realises69⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
