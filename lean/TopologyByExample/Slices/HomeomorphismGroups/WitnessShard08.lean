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
public import TopologyByExample.Spaces.RealLayeredSpace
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
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic102 _ _ fact1 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic11 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ fact4 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ fact3 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
private theorem fact8 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ fact10 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ fact9 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact13 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic102 _ _ fact0 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty ℚ := by
  have h22 : Nonempty ℚ := inferInstance
  exact h22
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h23 : Nonempty ℚ := condition14
  propLogic94 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact16 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
private theorem fact17 : T2Space ℚ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
private theorem fact18 : T1Space ℚ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
private theorem fact19 : T0Space ℚ :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
private theorem fact20 : T0Space (sp0) :=
  propLogic19 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact21 : ¬(T1Space (sp0)) :=
  have _h35 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact24 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact25 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
private theorem fact26 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic19 _ _ fact26 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h49 : Nonempty ℚ := condition14
  propLogic95 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic96 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h56 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact32 : ¬(T2Space (sp0)) :=
  have _h60 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact20 fact32 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact34 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
private theorem fact35 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact36 : ¬(CompactSpace (sp0)) :=
  propLogic102 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact37 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic96 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact38 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact39 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact40 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic102 _ _ fact34 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact41 : ¬(DiscreteTopology (sp0)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact42 : ¬(Finite ℚ) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact43 : ¬(Finite (sp0)) :=
  propLogic102 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact45 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ fact4 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact46 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact47 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ fact10 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact48 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ fact9 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact49 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic102 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h94 : Nonempty ℚ := condition14
  propLogic94 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact51 : T0Space (sp2) :=
  propLogic19 _ _ fact19 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact52 : ¬(T1Space (sp2)) :=
  have _h100 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact53 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact50 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic19 _ _ fact26 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h110 : Nonempty ℚ := condition14
  propLogic95 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic96 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact60 : Countable ℚ := inferInstance
private theorem fact61 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h119 : Nonempty ℚ := condition14
  propLogic127 _ _ fact61 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact63 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h123 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact65 : ¬(T2Space (sp2)) :=
  have _h127 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact66 : CompactSpace (sp2) :=
  propLogic96 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact67 : PreconnectedSpace (sp2) :=
  propLogic96 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact68 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h134 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact69 : ¬(DiscreteTopology (sp2)) :=
  have _h137 : Nonempty ℚ := condition14
  propLogic53 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact70 : ¬(Finite (sp2)) :=
  propLogic102 _ _ fact42 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact71 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact72 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic21 _ _ _ fact60 fact3 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (ℚ)))
private theorem fact73 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact74 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact75 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact76 : ¬(Subsingleton ℚ) :=
  have _h147 : Nonempty ℚ := condition14
  propLogic11 _ _ fact75 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact77 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic14 _ _ _ fact7 fact76 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact78 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic100 _ _ _ fact60 fact78 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact80 : CompletelyRegularSpace ℚ :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
private theorem fact81 : ZeroDimensionalSpace ℚ :=
  propLogic15 _ _ _ fact60 fact80 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
private theorem fact82 : ¬(IndiscreteTopology ℚ) :=
  propLogic11 _ _ fact35 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact83 : ¬(PreconnectedSpace ℚ) :=
  propLogic5 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic102 _ _ Shared01.fact89 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ Shared01.fact79 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ Shared01.fact74 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ Shared01.fact62 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ Shared01.fact61 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic19 _ _ Shared01.fact65 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty ℝ := by
  have h175 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h175
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h176 : Nonempty ℝ := condition90
  propLogic94 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact92 : T0Space (sp1) :=
  propLogic19 _ _ Shared01.fact92 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact93 : ¬(T1Space (sp1)) :=
  have _h182 : Nonempty ℝ := condition90
  propLogic53 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact94 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact91 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact97 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic19 _ _ Shared01.fact80 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h192 : Nonempty ℝ := condition90
  propLogic95 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact99 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic96 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact98 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h199 : Nonempty ℝ := condition90
  propLogic53 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact102 : ¬(T2Space (sp1)) :=
  have _h203 : Nonempty ℝ := condition90
  propLogic53 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic16 _ _ _ fact92 fact102 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact104 : ¬(CompactSpace (sp1)) :=
  propLogic102 _ _ Shared01.fact64 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact105 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic96 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact106 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h216 : Nonempty ℝ := condition90
  propLogic53 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact109 : ¬(DiscreteTopology (sp1)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact110 : ¬(Finite (sp1)) :=
  propLogic102 _ _ Shared01.fact78 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact111 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h222 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h221 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic104 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact79 fact111 Shared00.fact94 h222
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h224 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h223 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact76 Shared00.fact85 h224
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h226 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h225 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic105 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact111 Shared00.fact76 Shared00.fact84 h226
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h228 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h227 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic105 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact111 Shared00.fact76 Shared00.fact84 h228
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h230 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h229 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic41 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact80 fact111 Shared00.fact83 h230
  exact h229
private theorem fact117 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h233 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h232 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic21 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact117 Shared00.fact90 h233
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h234 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact76 fact118 h234
  exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h237 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h236 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact93 h237
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h238 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h235 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact120 h238
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h240 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h239 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact118 h240
  exact h239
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
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact62, fact64, fact52, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact52) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact51, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨fact1, fact4, fact3, fact10, fact9, fact0, fact25, fact8, fact71, fact72, fact26, fact74, fact77, fact73, fact79, fact7, fact18, fact17, fact35, fact83, fact16, fact78, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false fact1) (dec_false fact4) (dec_false fact3) (dec_false fact10) (dec_false fact9) (dec_false fact0) (dec_true fact25) (dec_true fact8) (dec_true fact71) (dec_false fact72) (dec_true fact26) (dec_true fact74) (dec_false fact77) (dec_true fact73) (dec_false fact79) (dec_true fact7) (dec_true fact18) (dec_true fact17) (dec_false fact35) (dec_false fact83) (dec_true fact16) (dec_false fact78) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, fact19, realises3⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact84, fact85, fact86, fact87, fact88, fact89, fact91, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact103, fact93, fact102, fact104, fact106, fact107, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact91) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact103) (dec_false fact93) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_false fact107) (dec_false fact109) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact92, realises11⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared00.fact95, Shared00.fact88, Shared00.fact82, fact111, Shared00.fact96, fact112, Shared00.fact78, fact113, fact114, Shared00.fact77, Shared00.fact89, Shared00.fact79, Shared00.fact91, fact115, fact116, fact119, Shared00.fact85, fact118, Shared00.fact86, fact121, fact122, Shared00.fact84, Shared00.fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared00.fact95) (dec_false Shared00.fact88) (dec_false Shared00.fact82) (dec_true fact111) (dec_false Shared00.fact96) (dec_false fact112) (dec_true Shared00.fact78) (dec_false fact113) (dec_false fact114) (dec_true Shared00.fact77) (dec_true Shared00.fact89) (dec_true Shared00.fact79) (dec_false Shared00.fact91) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false Shared00.fact85) (dec_false fact118) (dec_false Shared00.fact86) (dec_true fact121) (dec_false fact122) (dec_false Shared00.fact84) (dec_false Shared00.fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared00.fact76, realises76⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
