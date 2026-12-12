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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CollapsedBernstein
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.Rationals
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private noncomputable abbrev sp0 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic95 _ _ fact1 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ fact4 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ fact3 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
private theorem fact8 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
private theorem fact10 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic3 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
private theorem fact11 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ fact10 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ fact9 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact13 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic95 _ _ fact0 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty ℚ := by
  have h22 : Nonempty ℚ := inferInstance
  exact h22
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h23 : Nonempty ℚ := condition14
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact16 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
private theorem fact17 : T2Space ℚ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
private theorem fact18 : T1Space ℚ :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
private theorem fact19 : T0Space ℚ :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
private theorem fact20 : T0Space (sp1) :=
  propLogic9 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact21 : ¬(T1Space (sp1)) :=
  have _h35 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact22 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact24 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact25 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
private theorem fact26 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
private theorem fact27 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic9 _ _ fact26 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h49 : Nonempty ℚ := condition14
  propLogic83 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic84 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h56 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact32 : ¬(T2Space (sp1)) :=
  have _h60 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ _ fact20 fact32 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact34 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
private theorem fact35 : ¬(CompactSpace ℚ) :=
  propLogic12 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact36 : ¬(CompactSpace (sp1)) :=
  propLogic95 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact37 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic84 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact38 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact39 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic12 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact40 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic95 _ _ fact34 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact41 : ¬(DiscreteTopology (sp1)) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact42 : ¬(Finite ℚ) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact43 : ¬(Finite (sp1)) :=
  propLogic95 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic95 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact45 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ fact4 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact46 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ fact3 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact47 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ fact10 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact48 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic95 _ _ fact9 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact49 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic95 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h94 : Nonempty ℚ := condition14
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact51 : T0Space (sp2) :=
  propLogic9 _ _ fact19 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact52 : ¬(T1Space (sp2)) :=
  have _h100 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic3 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic9 _ _ fact26 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h110 : Nonempty ℚ := condition14
  propLogic83 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact60 : Countable ℚ := inferInstance
private theorem fact61 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h119 : Nonempty ℚ := condition14
  propLogic110 _ _ fact61 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact63 : ¬(T2Space (sp2)) :=
  have _h123 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic3 _ _ _ fact51 fact63 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact65 : CompactSpace (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact66 : PreconnectedSpace (sp2) :=
  propLogic84 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h131 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact68 : ¬(DiscreteTopology (sp2)) :=
  have _h134 : Nonempty ℚ := condition14
  propLogic52 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact69 : ¬(Finite (sp2)) :=
  propLogic95 _ _ fact42 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact70 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic111 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (ℚ)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact73 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact74 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact75 : ¬(Subsingleton ℚ) :=
  have _h144 : Nonempty ℚ := condition14
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic13 _ _ _ fact7 fact75 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact77 : ¬(DiscreteTopology ℚ) :=
  propLogic12 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact78 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic93 _ _ _ fact60 fact77 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact79 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
private theorem fact80 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
private theorem fact81 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) :=
  propLogic10 _ _ _ fact80 fact75 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (ℚ)))
private theorem fact82 : ¬(PreconnectedSpace ℚ) :=
  propLogic34 _ _ _ fact60 fact81 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (ℚ)))
private theorem fact83 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic118 _ _ Shared00.fact68 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact84 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic118 _ _ Shared00.fact57 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic118 _ _ Shared00.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact86 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic118 _ _ Shared00.fact39 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic118 _ _ Shared00.fact38 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact88 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact61 Shared00.fact61 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact89 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact63 Shared00.fact63 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact90 : T2Space (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact69 Shared00.fact69 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic79 _ _ _ _ fact88 fact89 fact90 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact92 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact93 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact94 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty ℝ := by
  have h183 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h183
private theorem fact96 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h184 : Nonempty ℝ := condition95
  have _h185 : Nonempty ℝ := condition95
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact97 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ Shared00.fact73 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact98 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic54 _ _ _ fact96 fact97 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact99 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ Shared00.fact54 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic45 _ _ _ fact96 fact99 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact101 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ Shared00.fact58 Shared00.fact58 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact102 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact66 Shared00.fact66 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact103 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic121 _ _ Shared00.fact60 Shared00.fact60 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact104 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic120 _ _ Shared00.fact65 Shared00.fact65 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact105 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact106 : T1Space (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact70 Shared00.fact70 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact107 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ Shared00.fact41 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact108 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact64 Shared00.fact64 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact109 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic119 _ _ Shared00.fact56 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact110 : T0Space (ℝ ⊕ ℝ) :=
  propLogic37 _ _ Shared00.fact71 Shared00.fact71 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty Unit := by
  have h213 : Nonempty Unit := inferInstance
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h215 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h215
private theorem fact113 : TopologyByExample.RigidSpace (sp0) :=
  have _h214 : Nonempty Unit := condition111
  have _h216 : Nontrivial TopologyByExample.OpenRigidDendrite := condition112
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact83 Shared02.fact74 Shared01.fact58 Shared03.fact85 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact114 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic17 _ _ _ _ Shared02.fact74 Shared03.fact89 Shared02.fact79 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h222 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h222
private theorem fact116 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h221 : Nonempty Unit := condition111
  have _h223 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic123 _ _ _ _ _ Shared01.fact65 Shared01.fact70 Shared02.fact85 fact114 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact117 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h226 : Nonempty Unit := condition111
  have _h227 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic65 _ _ _ _ _ Shared01.fact65 Shared01.fact67 Shared02.fact86 fact114 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact118 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h230 : Nonempty Unit := condition111
  have _h231 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic65 _ _ _ _ _ Shared01.fact65 Shared01.fact59 Shared02.fact68 fact114 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact119 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h234 : Nonempty Unit := condition111
  have _h235 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic124 _ _ _ _ _ Shared01.fact65 Shared01.fact82 Shared02.fact95 fact114 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact120 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h238 : Nonempty Unit := condition111
  have _h239 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic65 _ _ _ _ _ Shared01.fact65 Shared01.fact63 Shared02.fact70 fact114 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact121 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h242 : Nonempty Unit := condition111
  have _h243 : Nontrivial TopologyByExample.OpenRigidDendrite := condition112
  propLogic66 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact83 Shared02.fact74 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact122 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic12 _ _ fact121 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact123 : ¬(PreconnectedSpace (sp0)) :=
  have _h249 : Nonempty Unit := condition111
  have _h250 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact124 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic67 _ _ _ Shared02.fact97 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact125 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic54 _ _ _ fact123 fact124 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact126 : ¬(DiscreteTopology (sp0)) :=
  propLogic67 _ _ _ Shared02.fact89 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact127 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic45 _ _ _ fact123 fact126 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact128 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h260 : Nonempty Unit := condition111
  have _h261 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic102 _ _ _ _ Shared01.fact65 fact114 Shared02.fact91 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact129 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic67 _ _ _ Shared02.fact93 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact130 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h266 : Nonempty Unit := condition111
  have _h267 : Nonempty TopologyByExample.OpenRigidDendrite := condition115
  propLogic69 _ _ _ _ Shared01.fact65 Shared01.fact72 fact114 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact131 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact132 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h272 : Nonempty Unit := condition111
  have _h273 : Nontrivial TopologyByExample.OpenRigidDendrite := condition112
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact77 Shared02.fact83 Shared01.fact83 Shared02.fact74 Shared02.fact84 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic12 _ _ fact122 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact134 : T1Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact81 Shared03.fact89 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact135 : T2Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact80 Shared03.fact88 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact136 : ¬(CompactSpace (sp0)) :=
  propLogic67 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic68 _ _ _ Shared01.fact73 Shared03.fact81 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact138 : ¬(Finite (sp0)) :=
  propLogic67 _ _ _ Shared02.fact90 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact139 : T0Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact79 Shared03.fact86 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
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
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact83, fact84, fact85, fact86, fact87, fact91, fact94, fact93, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact92, fact106, fact90, fact107, fact96, fact108, fact99, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact91) (dec_true fact94) (dec_true fact93) (dec_false fact98) (dec_false fact100) (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_true fact92) (dec_true fact106) (dec_true fact90) (dec_false fact107) (dec_false fact96) (dec_true fact108) (dec_false fact99) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact110, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact113, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact123, fact137, fact126, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact113) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact123) (dec_true fact137) (dec_false fact126) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact139, realises50⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
