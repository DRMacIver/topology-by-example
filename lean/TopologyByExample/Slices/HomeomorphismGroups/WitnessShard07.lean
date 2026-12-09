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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (ℝ)
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic92 _ _ Shared02.fact69 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic92 _ _ Shared02.fact65 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic92 _ _ Shared02.fact63 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic92 _ _ Shared02.fact59 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic92 _ _ Shared02.fact58 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic92 _ _ Shared02.fact62 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic81 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic8 _ _ fact7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact9 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact10 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact11 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic93 _ _ Shared02.fact67 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h26 : Nonempty ℚ := condition6
  propLogic83 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact13 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact15 : Countable ℚ := inferInstance
private theorem fact16 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h35 : Nonempty ℚ := condition6
  propLogic85 _ _ fact16 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : T0Space (sp2) :=
  propLogic93 _ _ Shared02.fact72 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact19 : ¬(T2Space (sp2)) :=
  have _h41 : Nonempty ℚ := condition6
  propLogic50 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact21 : ¬(T1Space (sp2)) :=
  have _h45 : Nonempty ℚ := condition6
  propLogic50 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact22 : CompactSpace (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact23 : PreconnectedSpace (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact24 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h52 : Nonempty ℚ := condition6
  propLogic50 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact25 : ¬(DiscreteTopology (sp2)) :=
  have _h55 : Nonempty ℚ := condition6
  propLogic50 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact26 : ¬(Finite (sp2)) :=
  propLogic92 _ _ Shared02.fact64 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact27 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact28 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact29 : ¬(DiscreteTopology ℚ) :=
  propLogic8 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact30 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic28 _ _ _ _ fact28 Shared02.fact72 fact29 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℚ)))
private theorem fact31 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact33 : ¬(Subsingleton ℚ) :=
  have _h67 : Nonempty ℚ := condition6
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact34 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic3 _ _ _ Shared02.fact56 fact33 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic79 _ _ _ fact15 fact29 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact36 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic0 _ _ Shared02.fact68 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
private theorem fact37 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
private theorem fact38 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) :=
  propLogic6 _ _ _ fact37 fact33 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (ℚ)))
private theorem fact39 : ¬(PreconnectedSpace ℚ) :=
  propLogic29 _ _ _ fact15 fact38 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (ℚ)))
private theorem fact40 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic92 _ _ Shared00.fact52 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ Shared00.fact41 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact42 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ Shared00.fact37 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact43 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ Shared00.fact25 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact44 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ Shared00.fact24 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact45 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic93 _ _ Shared00.fact28 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty ℝ := by
  have h93 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h93
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h94 : Nonempty ℝ := condition46
  propLogic81 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic93 _ _ Shared00.fact42 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact52 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h105 : Nonempty ℝ := condition46
  propLogic83 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact53 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic84 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h112 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact56 : T0Space (sp0) :=
  propLogic93 _ _ Shared00.fact55 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact57 : ¬(T2Space (sp0)) :=
  have _h118 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact59 : ¬(T1Space (sp0)) :=
  have _h122 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact60 : ¬(CompactSpace (sp0)) :=
  propLogic92 _ _ Shared00.fact27 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact61 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic84 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact62 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact63 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic8 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h134 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact65 : ¬(DiscreteTopology (sp0)) :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact66 : ¬(Finite (sp0)) :=
  propLogic92 _ _ Shared00.fact40 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact67 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact52 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ Shared00.fact41 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ Shared00.fact37 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ Shared00.fact25 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ Shared00.fact24 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic93 _ _ Shared00.fact28 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h152 : Nonempty ℝ := condition46
  propLogic81 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic8 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic93 _ _ Shared00.fact42 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h163 : Nonempty ℝ := condition46
  propLogic83 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact79 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact81 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
private theorem fact82 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact81 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
private theorem fact83 : LindelofSpace ℝ :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
private theorem fact84 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic42 _ _ _ Shared00.fact48 fact83 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h176 : Nonempty ℝ := condition46
  propLogic85 _ _ fact84 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact86 : T0Space (sp1) :=
  propLogic93 _ _ Shared00.fact55 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact87 : ¬(T2Space (sp1)) :=
  have _h182 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact89 : ¬(T1Space (sp1)) :=
  have _h186 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact90 : CompactSpace (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact91 : PreconnectedSpace (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact92 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h193 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact93 : ¬(DiscreteTopology (sp1)) :=
  have _h196 : Nonempty ℝ := condition46
  propLogic50 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact94 : ¬(Finite (sp1)) :=
  propLogic92 _ _ Shared00.fact40 («conditional_rule.open-extension-finite» (X := (ℝ)))
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact17, fact20, fact21, fact19, fact22, fact23, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_false fact17) (dec_false fact20) (dec_false fact21) (dec_false fact19) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact18, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨Shared02.fact69, Shared02.fact65, Shared02.fact63, Shared02.fact59, Shared02.fact58, Shared02.fact62, Shared02.fact66, Shared02.fact57, fact27, fact30, Shared02.fact67, fact31, fact34, fact28, fact35, Shared02.fact56, Shared02.fact71, Shared02.fact70, Shared02.fact61, fact39, Shared02.fact68, fact29, Shared02.fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false Shared02.fact69) (dec_false Shared02.fact65) (dec_false Shared02.fact63) (dec_false Shared02.fact59) (dec_false Shared02.fact58) (dec_false Shared02.fact62) (dec_true Shared02.fact66) (dec_true Shared02.fact57) (dec_true fact27) (dec_false fact30) (dec_true Shared02.fact67) (dec_true fact31) (dec_false fact34) (dec_true fact28) (dec_false fact35) (dec_true Shared02.fact56) (dec_true Shared02.fact71) (dec_true Shared02.fact70) (dec_false Shared02.fact61) (dec_false fact39) (dec_true Shared02.fact68) (dec_false fact29) (dec_false Shared02.fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact72, realises3⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact40, fact41, fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact58, fact59, fact57, fact60, fact62, fact63, fact65, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact59) (dec_false fact57) (dec_false fact60) (dec_true fact62) (dec_false fact63) (dec_false fact65) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact56, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact85, fact88, fact89, fact87, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_false fact87) (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact86, realises12⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
