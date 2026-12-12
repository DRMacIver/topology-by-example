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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension (ℝ)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic107 _ _ fact1 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ fact4 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ fact3 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
private theorem fact8 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic14 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ fact10 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ fact9 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact13 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic107 _ _ fact0 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty ℚ := by
  have h22 : Nonempty ℚ := inferInstance
  exact h22
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h23 : Nonempty ℚ := condition14
  propLogic99 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact16 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
private theorem fact17 : T2Space ℚ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
private theorem fact18 : T1Space ℚ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
private theorem fact19 : T0Space ℚ :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
private theorem fact20 : T0Space (sp0) :=
  propLogic38 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact21 : ¬(T1Space (sp0)) :=
  have _h35 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact24 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact25 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
private theorem fact26 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ fact26 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h49 : Nonempty ℚ := condition14
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h56 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact32 : ¬(T2Space (sp0)) :=
  have _h60 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ _ fact20 fact32 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact34 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
private theorem fact35 : ¬(CompactSpace ℚ) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact36 : ¬(CompactSpace (sp0)) :=
  propLogic107 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact37 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact38 : PreconnectedSpace (sp0) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact39 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact40 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic107 _ _ fact34 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact41 : ¬(DiscreteTopology (sp0)) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact42 : ¬(Finite ℚ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact43 : ¬(Finite (sp0)) :=
  propLogic107 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic107 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact45 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ fact4 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact46 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact47 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ fact10 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact48 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ fact9 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact49 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic107 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h94 : Nonempty ℚ := condition14
  propLogic99 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact51 : T0Space (sp3) :=
  propLogic38 _ _ fact19 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact52 : ¬(T1Space (sp3)) :=
  have _h100 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ fact26 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h110 : Nonempty ℚ := condition14
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic101 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact60 : Countable ℚ := inferInstance
private theorem fact61 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h119 : Nonempty ℚ := condition14
  propLogic127 _ _ fact61 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact63 : ¬(T2Space (sp3)) :=
  have _h123 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ _ fact51 fact63 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp3)))
private theorem fact65 : CompactSpace (sp3) :=
  propLogic101 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact66 : PreconnectedSpace (sp3) :=
  propLogic101 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h131 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact68 : ¬(DiscreteTopology (sp3)) :=
  have _h134 : Nonempty ℚ := condition14
  propLogic55 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact69 : ¬(Finite (sp3)) :=
  propLogic107 _ _ fact42 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact70 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic133 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (ℚ)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact73 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact74 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact75 : ¬(Subsingleton ℚ) :=
  have _h144 : Nonempty ℚ := condition14
  propLogic6 _ _ fact74 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic8 _ _ _ fact7 fact75 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact77 : ¬(DiscreteTopology ℚ) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact78 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic105 _ _ _ fact60 fact77 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact79 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
private theorem fact80 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
private theorem fact81 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) :=
  propLogic15 _ _ _ fact80 fact75 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (ℚ)))
private theorem fact82 : ¬(PreconnectedSpace ℚ) :=
  propLogic13 _ _ _ fact60 fact81 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (ℚ)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact92 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact84 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact82 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact77 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact86 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact65 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact64 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic38 _ _ Shared00.fact68 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition89 : Nonempty ℝ := by
  have h172 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h172
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h173 : Nonempty ℝ := condition89
  propLogic99 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact91 : T0Space (sp1) :=
  propLogic38 _ _ Shared00.fact97 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact92 : ¬(T1Space (sp1)) :=
  have _h179 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact95 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact90 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact96 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ Shared00.fact83 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact97 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h189 : Nonempty ℝ := condition89
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact98 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic101 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact99 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h196 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact101 : ¬(T2Space (sp1)) :=
  have _h200 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ _ fact91 fact101 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact103 : ¬(CompactSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact67 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact104 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic101 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact105 : PreconnectedSpace (sp1) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact106 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h213 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact108 : ¬(DiscreteTopology (sp1)) :=
  propLogic7 _ _ fact107 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact109 : ¬(Finite (sp1)) :=
  propLogic107 _ _ Shared00.fact81 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ Shared00.fact92 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared00.fact82 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact112 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared00.fact77 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact113 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared00.fact65 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact114 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared00.fact64 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact115 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic38 _ _ Shared00.fact68 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h231 : Nonempty ℝ := condition89
  propLogic99 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact117 : T0Space (sp2) :=
  propLogic38 _ _ Shared00.fact97 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact118 : ¬(T1Space (sp2)) :=
  have _h237 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact119 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact120 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact121 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact122 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ Shared00.fact83 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact123 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h247 : Nonempty ℝ := condition89
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact124 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact125 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact126 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h254 : Nonempty ℝ := condition89
  propLogic127 _ _ Shared00.fact94 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact127 : ¬(T2Space (sp2)) :=
  have _h258 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ _ fact117 fact127 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact129 : CompactSpace (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact130 : PreconnectedSpace (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact131 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h266 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact132 : ¬(DiscreteTopology (sp2)) :=
  have _h269 : Nonempty ℝ := condition89
  propLogic55 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact133 : ¬(Finite (sp2)) :=
  propLogic107 _ _ Shared00.fact81 («conditional_rule.open-extension-finite» (X := (ℝ)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact2, fact5, fact6, fact11, fact12, fact13, fact15, fact22, fact23, fact24, fact27, fact28, fact29, fact30, fact31, fact33, fact21, fact32, fact36, fact38, fact39, fact41, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact2) (dec_false fact5) (dec_false fact6) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact27) (dec_false fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact33) (dec_false fact21) (dec_false fact32) (dec_false fact36) (dec_true fact38) (dec_false fact39) (dec_false fact41) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact20, realises0⟩
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact62, fact64, fact52, fact63, fact65, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact52) (dec_false fact63) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact51, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨fact1, fact4, fact3, fact10, fact9, fact0, fact25, fact8, fact70, fact71, fact26, fact73, fact76, fact72, fact78, fact7, fact18, fact17, fact35, fact82, fact16, fact77, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false fact1) (dec_false fact4) (dec_false fact3) (dec_false fact10) (dec_false fact9) (dec_false fact0) (dec_true fact25) (dec_true fact8) (dec_true fact70) (dec_false fact71) (dec_true fact26) (dec_true fact73) (dec_false fact76) (dec_true fact72) (dec_false fact78) (dec_true fact7) (dec_true fact18) (dec_true fact17) (dec_false fact35) (dec_false fact82) (dec_true fact16) (dec_false fact77) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, fact19, realises3⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact92, fact101, fact103, fact105, fact106, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact90) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact92) (dec_false fact101) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact91, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact128, fact118, fact127, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact118) (dec_false fact127) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact117, realises12⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
