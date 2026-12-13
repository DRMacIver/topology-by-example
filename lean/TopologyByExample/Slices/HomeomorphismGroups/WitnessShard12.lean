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
public import TopologyByExample.Spaces.SharpLayeredSpace
import TopologyByExample.Spaces.Sierpinski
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
import TopologyByExample.Theorems.MediumCluster1MainClosures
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
import TopologyByExample.Theorems.TailCleanup2MainClosures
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
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact2 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact5 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact7 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
private theorem fact8 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic21 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact9 : ¬(CompletelyNormalSpace TopologyByExample.SierpinskiCube) := TopologyByExample.MediumCluster1MainClosures.SierpinskiCube.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) := by
  have h16 : (∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.SierpinskiCube) := by
    clear * -
    let X : Type _ := TopologyByExample.SierpinskiCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.SierpinskiCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.SierpinskiCube)
  have h15 : ¬(∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) := propLogic7 (CompletelyNormalSpace TopologyByExample.SierpinskiCube) (∃ o : LinearOrder TopologyByExample.SierpinskiCube, @OrderTopology TopologyByExample.SierpinskiCube _ o.toPreorder) fact9 h16
  exact h15
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic25 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact13 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic0 _ _ _ fact7 fact13 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
private theorem fact17 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic12 _ _ _ fact16 fact17 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact20 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic31 _ _ _ _ fact20 fact7 fact13 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact23 : Countable TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact24 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic77 _ _ _ fact23 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
private theorem fact25 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic0 _ _ _ fact7 fact25 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact27 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
private theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact29 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic3 _ _ Shared00.fact98 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact32 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic5 _ _ Shared00.fact98 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact35 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic31 _ _ _ _ Shared00.fact99 Shared00.fact100 Shared00.fact101 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic10 _ _ fact35 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Prop)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic0 _ _ _ Shared00.fact100 Shared00.fact101 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem fact38 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact40 : BaireSpace Prop :=
  propLogic5 _ _ Shared00.fact112 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Prop)))
private theorem fact41 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
private theorem fact42 : TopologyByExample.CountableDimensionalSpace Prop :=
  propLogic3 _ _ Shared00.fact107 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty Prop := by
  have h70 : Nonempty Prop := inferInstance
  exact h70
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  have _h71 : Nonempty Prop := condition43
  propLogic156 _ _ _ _ _ fact40 fact41 fact42 Shared00.fact100 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t0-nonempty-implies-hfpp» (X := (Prop)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem fact46 : SecondCountableTopology Prop :=
  propLogic3 _ _ Shared00.fact98 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic15 _ _ _ fact46 fact35 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Prop)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic0 _ _ _ Shared00.fact100 Shared00.fact108 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.FourPointCrown := by
  have h82 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.SierpinskiCube := by
  have h84 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h84
private theorem fact51 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h83 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h85 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic50 _ _ _ Shared01.fact75 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact52 : Finite (sp0) :=
  propLogic44 _ _ _ Shared01.fact58 fact2 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact53 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp0)))
private theorem fact54 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp0)))
private theorem fact55 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  have _h94 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h95 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic52 _ _ _ fact0 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact56 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp0)))
private theorem fact57 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact76 fact8 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact58 : TopologyByExample.AnticompactSpace TopologyByExample.FourPointCrown :=
  propLogic5 _ _ Shared01.fact58 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact59 : TopologyByExample.AnticompactSpace TopologyByExample.SierpinskiCube :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact60 : TopologyByExample.AnticompactSpace (sp0) :=
  propLogic44 _ _ _ fact58 fact59 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic28 _ _ _ fact57 fact60 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact62 : ¬(DiscreteTopology (sp0)) :=
  have _h111 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic89 _ _ Shared01.fact70 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic25 _ _ _ fact57 fact62 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact64 : T0Space (sp0) :=
  propLogic44 _ _ _ Shared01.fact73 fact7 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact65 : ¬(T1Space (sp0)) :=
  have _h118 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h119 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic61 _ _ _ Shared01.fact67 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact66 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact71 fact19 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic9 _ _ _ fact57 fact62 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp0)))
private theorem fact71 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h131 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h132 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic50 _ _ _ Shared01.fact72 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact73 : Countable TopologyByExample.FourPointCrown :=
  propLogic5 _ _ Shared01.fact58 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact74 : Countable (sp0) :=
  propLogic44 _ _ _ fact73 fact23 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic77 _ _ _ fact74 fact62 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp0)) (h2 := h2))
private theorem fact76 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h144 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h145 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic61 _ _ _ Shared01.fact63 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ fact76 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact78 : ¬(T2Space (sp0)) :=
  have _h149 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h150 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic61 _ _ _ Shared01.fact68 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact79 : CompactSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact59 fact20 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact80 : PreconnectedSpace (sp0) :=
  propLogic44 _ _ _ Shared01.fact64 fact27 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h157 : Nonempty TopologyByExample.FourPointCrown := condition49
  have _h158 : Nonempty TopologyByExample.SierpinskiCube := condition50
  propLogic61 _ _ _ Shared01.fact69 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact82 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic65 _ _ _ Shared03.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h163 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty Bool := by
  have h166 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h166
  have h165 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h166
    exact (inferInstance))
  exact h165
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h164 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h167 : Nonempty Bool := condition84
  propLogic121 _ _ _ _ _ fact27 Shared03.fact39 fact3 Shared03.fact44 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h170 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h171 : Nonempty Bool := condition84
  propLogic121 _ _ _ _ _ fact27 Shared03.fact39 fact4 Shared03.fact45 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic64 _ _ _ fact0 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact88 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h176 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h177 : Nonempty Bool := condition84
  propLogic121 _ _ _ _ _ fact27 Shared03.fact39 fact5 Shared03.fact51 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h180 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h181 : Nonempty Bool := condition84
  propLogic122 _ _ _ _ _ fact27 Shared03.fact39 fact6 Shared03.fact42 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h184 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h185 : Nonempty Bool := condition84
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ fact27 Shared03.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact91 : T0Space (sp1) :=
  propLogic66 _ _ _ fact7 Shared03.fact3 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact92 : ¬(T1Space (sp1)) :=
  propLogic69 _ _ _ fact13 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic0 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact94 : ¬(PreconnectedSpace (sp1)) :=
  have _h195 : Nonempty TopologyByExample.SierpinskiCube := condition50
  have _h196 : Nonempty Bool := condition84
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact95 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact25 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact96 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic69 _ _ _ fact95 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ fact94 fact96 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact98 : ¬(DiscreteTopology (sp1)) :=
  propLogic69 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic49 _ _ _ fact94 fact98 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact100 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic45 _ _ _ fact19 Shared03.fact46 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic69 _ _ _ fact21 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact102 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h212 : Nontrivial TopologyByExample.SierpinskiCube := condition83
  have _h213 : Nonempty Bool := condition84
  propLogic60 _ _ _ _ fact27 Shared03.fact39 fact16 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact103 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact104 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic124 _ _ _ _ _ _ _ fact104 Shared03.fact33 fact8 fact11 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact106 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic11 _ _ _ fact7 fact13 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact107 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact108 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ fact107 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact109 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic69 _ _ _ fact108 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic10 _ _ fact109 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact111 : ¬(T2Space (sp1)) :=
  propLogic69 _ _ _ fact25 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact112 : CompactSpace (sp1) :=
  propLogic66 _ _ _ fact20 Shared03.fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact113 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic69 _ _ _ fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact114 : Finite (sp1) :=
  propLogic66 _ _ _ fact2 Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nontrivial Prop := by
  have h240 : Nontrivial Prop := inferInstance
  exact h240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty Unit := by
  have h242 : Nonempty Unit := inferInstance
  exact h242
private theorem fact117 : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h241 : Nontrivial Prop := condition115
  have _h243 : Nonempty Unit := condition116
  propLogic157 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact29 Shared03.fact72 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact118 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h246 : Nontrivial Prop := condition115
  have _h247 : Nonempty Unit := condition116
  propLogic125 _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact30 Shared03.fact84 («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact119 : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h250 : Nontrivial Prop := condition115
  have _h251 : Nonempty Unit := condition116
  propLogic125 _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact31 Shared03.fact81 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact120 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h254 : Nontrivial Prop := condition115
  have _h255 : Nonempty Unit := condition116
  propLogic92 _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact32 Shared03.fact73 («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact121 : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h258 : Nontrivial Prop := condition115
  have _h259 : Nonempty Unit := condition116
  propLogic125 _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact33 Shared03.fact96 («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact122 : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h262 : Nontrivial Prop := condition115
  have _h263 : Nonempty Unit := condition116
  propLogic92 _ _ _ _ _ Shared00.fact106 Shared03.fact97 fact34 Shared03.fact77 («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h266 : Nontrivial Prop := condition115
  have _h267 : Nonempty Unit := condition116
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact106 Shared03.fact97 («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem fact124 : T0Space ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared00.fact100 Shared03.fact93 («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem fact125 : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ Shared00.fact101 («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic0 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
private theorem fact127 : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h277 : Nonempty Prop := condition43
  have _h278 : Nonempty Unit := condition116
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem fact128 : ¬(TotallySeparatedSpace Prop) :=
  propLogic7 _ _ Shared00.fact108 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact129 : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ fact128 («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem fact130 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic58 _ _ _ fact127 fact129 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact131 : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ Shared00.fact110 («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact132 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic49 _ _ _ fact127 fact131 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact133 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogic44 _ _ _ Shared00.fact111 Shared03.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact134 : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ fact35 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem fact135 : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h294 : Nontrivial Prop := condition115
  have _h295 : Nonempty Unit := condition116
  propLogic60 _ _ _ _ Shared00.fact106 Shared03.fact97 fact44 («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem fact136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Prop) ⊕ (Unit))))
private theorem fact137 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic126 _ _ _ _ _ _ _ fact46 Shared03.fact90 Shared00.fact112 Shared00.fact110 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem fact138 : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ Shared00.fact104 («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogic10 _ _ fact138 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem fact140 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ Shared00.fact108 («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem fact141 : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared00.fact99 Shared03.fact76 («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic61 _ _ _ Shared00.fact109 («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem fact143 : Finite ((Prop) ⊕ (Unit)) :=
  propLogic53 _ _ _ Shared00.fact98 Shared03.fact83 («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h314 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h313 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h314
  exact h313
private theorem fact146 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h316 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h315 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h316
  exact h315
private theorem fact148 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact149 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h318 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h317 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic21 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 fact149 h318
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h322 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h321 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic5 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 h322
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h323 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h320 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h323
  exact h320
private theorem fact153 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
private theorem fact154 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_anticompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h326 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h325 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h326
  exact h325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h327 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h324 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic158 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 fact153 fact155 h327
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h328 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h319 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic16 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 fact156 h328
  exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h330 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h329 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact144 h330
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h332 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h331 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact158 h332
  exact h331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h334 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h333 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h334
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h337 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h336 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h337
  exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h338 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h335 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic15 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact161 h338
  exact h335
private theorem fact163 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h341 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h340 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h341
  exact h340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h342 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h339 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic127 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact163 fact164 h342
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h344 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h343 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic77 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 fact164 h344
  exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h346 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h345 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic15 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact146 h346
  exact h345
private theorem fact168 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h349 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h348 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic5 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 h349
  exact h348
private theorem fact170 : ¬(CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h351 : (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h350 : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact170 h351
  exact h350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h352 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h347 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic159 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 fact169 fact171 h352
  exact h347
private theorem fact173 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h354 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h353 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic16 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact173 fact161 h354
  exact h353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h356 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h355 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic14 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact163 fact152 fact172 h356
  exact h355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h359 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h358 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic5 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 h359
  exact h358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h360 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h357 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic5 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact176 h360
  exact h357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h362 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h361 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic10 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact171 h362
  exact h361
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact1, fact3, fact4, fact0, fact5, fact6, fact12, fact14, fact15, fact18, fact19, fact21, fact16, fact22, fact24, fact26, fact13, fact25, fact20, fact27, fact28, fact11, fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact1) (dec_true fact3) (dec_true fact4) (dec_false fact0) (dec_true fact5) (dec_true fact6) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact18) (dec_true fact19) (dec_false fact21) (dec_true fact16) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact13) (dec_false fact25) (dec_true fact20) (dec_true fact27) (dec_false fact28) (dec_false fact11) (dec_true fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, fact7, realises38⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact29, fact30, fact31, fact32, fact33, fact34, fact36, fact37, fact38, fact39, Shared00.fact111, fact35, fact44, fact45, fact47, fact48, Shared00.fact101, Shared00.fact108, Shared00.fact99, Shared00.fact106, Shared00.fact109, Shared00.fact110, Shared00.fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true Shared00.fact111) (dec_false fact35) (dec_true fact44) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false Shared00.fact101) (dec_false Shared00.fact108) (dec_true Shared00.fact99) (dec_true Shared00.fact106) (dec_false Shared00.fact109) (dec_false Shared00.fact110) (dec_true Shared00.fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared00.fact100, realises54⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact51, fact53, fact54, fact55, fact56, fact61, fact63, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact75, fact77, fact65, fact78, fact79, fact80, fact81, fact62, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact51) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_true fact61) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact75) (dec_false fact77) (dec_false fact65) (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_false fact62) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact64, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact82, fact85, fact86, fact87, fact88, fact89, fact90, fact93, fact97, fact99, fact100, fact101, fact102, fact103, fact105, fact110, fact92, fact111, fact112, fact94, fact113, fact98, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact82) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact93) (dec_false fact97) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact105) (dec_false fact110) (dec_false fact92) (dec_false fact111) (dec_true fact112) (dec_false fact94) (dec_false fact113) (dec_false fact98) (dec_true fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact91, realises66⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact126, fact130, fact132, fact133, fact134, fact135, fact136, fact137, fact139, fact125, fact140, fact141, fact127, fact142, fact131, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact126) (dec_false fact130) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact125) (dec_false fact140) (dec_true fact141) (dec_false fact127) (dec_false fact142) (dec_false fact131) (dec_true fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, fact124, realises69⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact145, fact147, fact150, fact144, fact157, fact146, fact151, fact158, fact159, fact149, fact160, fact152, fact162, fact165, fact166, fact167, fact172, fact174, fact175, fact177, fact178, fact164, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact145) (dec_false fact147) (dec_true fact150) (dec_false fact144) (dec_false fact157) (dec_false fact146) (dec_true fact151) (dec_false fact158) (dec_false fact159) (dec_true fact149) (dec_true fact160) (dec_true fact152) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact172) (dec_false fact174) (dec_false fact175) (dec_true fact177) (dec_false fact178) (dec_false fact164) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact163, realises78⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
