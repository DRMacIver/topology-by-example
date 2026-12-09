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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
Generated witness proof shard 11 for explicit study spaces.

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
private theorem fact0 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
private theorem fact1 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact2 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
private theorem fact3 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact5 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact6 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic26 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.finite-t0-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact8 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic12 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact9 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
private theorem fact10 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic5 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic76 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact13 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic3 _ _ _ fact15 fact10 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact18 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic3 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact20 : Countable TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic78 _ _ _ fact20 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
private theorem fact22 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
private theorem fact23 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ _ fact6 fact23 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact25 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact26 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact27 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
private theorem fact28 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact29 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidSquare)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidSquare)))
private theorem fact33 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
private theorem fact34 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic105 _ _ _ fact29 fact34 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem fact37 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
private theorem fact38 : T2Space TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
private theorem fact39 : T1Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
private theorem fact40 : T0Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidSquare)))
private theorem fact41 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
private theorem fact42 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact43 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic113 _ _ _ _ _ fact41 fact38 fact42 fact34 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact44 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic77 _ _ _ _ fact30 fact40 fact44 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidSquare)))
private theorem fact46 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem fact48 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem fact49 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h79 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic3 _ _ _ fact47 fact49 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact51 : ¬(Finite TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact52 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic17 _ _ _ fact28 fact51 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.RigidSquare)))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare) :=
  propLogic4 _ _ _ fact27 fact49 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RigidSquare)))
private theorem fact55 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
private theorem fact56 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
private theorem fact57 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic12 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
private theorem fact58 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
private theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic15 _ _ _ _ _ fact58 fact39 fact31 fact44 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidSquare)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogic4 _ _ _ fact47 fact49 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
private theorem fact61 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
private theorem fact62 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem fact63 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic1 _ _ Shared00.fact57 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem fact64 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
private theorem fact65 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact66 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem fact67 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Prop)))
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic76 _ _ _ Shared00.fact68 Shared00.fact65 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact70 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogic77 _ _ _ _ fact65 Shared00.fact67 Shared00.fact65 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Prop)))
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic7 _ _ _ Shared00.fact67 Shared00.fact63 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
private theorem fact73 : ¬(Subsingleton Prop) :=
  have _h126 : Nonempty Prop := inferInstance
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
private theorem fact74 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic4 _ _ _ fact62 fact73 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Prop)))
private theorem fact75 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic107 _ _ _ fact62 fact73 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
private theorem fact76 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic77 _ _ _ _ fact65 Shared00.fact67 Shared00.fact65 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop)))
private theorem fact77 : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogic78 _ _ _ Shared00.fact61 Shared00.fact65 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact1, fact3, fact4, fact0, fact5, fact7, fact12, fact13, fact14, fact16, fact17, fact18, fact15, fact19, fact21, fact24, fact22, fact23, fact25, fact9, fact26, fact11, fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact1) (dec_true fact3) (dec_true fact4) (dec_false fact0) (dec_true fact5) (dec_true fact7) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact16) (dec_true fact17) (dec_false fact18) (dec_true fact15) (dec_false fact19) (dec_false fact21) (dec_false fact24) (dec_false fact22) (dec_false fact23) (dec_true fact25) (dec_true fact9) (dec_false fact26) (dec_false fact11) (dec_true fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, fact6, realises38⟩
-- 11111100000010001111100: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidSquare) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidSquare) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (T1Space TopologyByExample.RigidSquare) ∧ (T2Space TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(Finite TopologyByExample.RigidSquare)) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact35, fact36, fact45, fact50, fact52, fact53, fact47, fact54, fact59, fact60, fact39, fact38, fact41, fact61, fact37, fact44, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_false fact35) (dec_false fact36) (dec_false fact45) (dec_false fact50) (dec_false fact52) (dec_false fact53) (dec_true fact47) (dec_false fact54) (dec_false fact59) (dec_false fact60) (dec_true fact39) (dec_true fact38) (dec_true fact41) (dec_true fact61) (dec_true fact37) (dec_false fact44) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, fact40, realises53⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, Shared00.fact66, fact74, fact75, fact76, fact77, fact72, Shared00.fact62, Shared00.fact63, Shared00.fact58, Shared00.fact60, Shared00.fact64, Shared00.fact65, Shared00.fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true Shared00.fact66) (dec_false fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact72) (dec_false Shared00.fact62) (dec_false Shared00.fact63) (dec_true Shared00.fact58) (dec_true Shared00.fact60) (dec_false Shared00.fact64) (dec_false Shared00.fact65) (dec_true Shared00.fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared00.fact67, realises54⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
