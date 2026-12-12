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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (ℝ)
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ Shared02.fact77 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared02.fact73 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared02.fact71 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared02.fact67 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ Shared02.fact66 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic107 _ _ Shared02.fact70 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic99 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp2) :=
  propLogic45 _ _ Shared02.fact80 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp2)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic45 _ _ Shared02.fact75 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact17 : Countable ℚ := inferInstance
private theorem fact18 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h40 : Nonempty ℚ := condition6
  propLogic130 _ _ fact18 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact20 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h44 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact22 : ¬(T2Space (sp2)) :=
  have _h48 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact23 : CompactSpace (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact24 : PreconnectedSpace (sp2) :=
  propLogic101 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h55 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact26 : ¬(DiscreteTopology (sp2)) :=
  have _h58 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact27 : ¬(Finite (sp2)) :=
  propLogic107 _ _ Shared02.fact72 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact28 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact29 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic119 _ _ _ Shared02.fact65 Shared02.fact67 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (ℚ)))
private theorem fact30 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact31 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact33 : ¬(Subsingleton ℚ) :=
  have _h68 : Nonempty ℚ := condition6
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact34 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic9 _ _ _ Shared02.fact64 fact33 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact35 : ¬(DiscreteTopology ℚ) :=
  propLogic8 _ _ Shared02.fact68 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic105 _ _ _ fact17 fact35 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact37 : CompletelyRegularSpace ℚ :=
  propLogic0 _ _ Shared02.fact64 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
private theorem fact38 : ZeroDimensionalSpace ℚ :=
  propLogic35 _ _ _ fact17 fact37 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
private theorem fact39 : ¬(IndiscreteTopology ℚ) :=
  propLogic7 _ _ Shared02.fact69 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact40 : ¬(PreconnectedSpace ℚ) :=
  propLogic22 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem fact41 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic107 _ _ Shared00.fact115 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact42 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ Shared00.fact105 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact43 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ Shared00.fact100 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact44 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ Shared00.fact87 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic107 _ _ Shared00.fact86 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact46 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic45 _ _ Shared00.fact90 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty ℝ := by
  have h96 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h96
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h97 : Nonempty ℝ := condition47
  propLogic99 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact49 : T0Space (sp0) :=
  propLogic45 _ _ Shared00.fact118 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact50 : ¬(T1Space (sp0)) :=
  have _h103 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact51 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact52 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic45 _ _ Shared00.fact106 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact55 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h113 : Nonempty ℝ := condition47
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact56 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact57 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h120 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact59 : ¬(T2Space (sp0)) :=
  have _h124 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact49 fact59 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact61 : ¬(CompactSpace (sp0)) :=
  propLogic107 _ _ Shared00.fact89 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact62 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact63 : PreconnectedSpace (sp0) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic8 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h137 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact66 : ¬(DiscreteTopology (sp0)) :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact67 : ¬(Finite (sp0)) :=
  propLogic107 _ _ Shared00.fact104 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic107 _ _ Shared00.fact115 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact69 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact105 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact70 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact100 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact87 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact72 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ Shared00.fact86 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact73 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic45 _ _ Shared00.fact90 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact74 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h155 : Nonempty ℝ := condition47
  propLogic99 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact75 : T0Space (sp1) :=
  propLogic45 _ _ Shared00.fact118 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact76 : ¬(T1Space (sp1)) :=
  have _h161 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact77 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact79 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic45 _ _ Shared00.fact106 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h171 : Nonempty ℝ := condition47
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact82 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact84 : SecondCountableTopology ℝ :=
  propLogic0 _ _ Shared00.fact103 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
private theorem fact85 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem fact86 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h182 : Nonempty ℝ := condition47
  propLogic130 _ _ fact85 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact87 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h186 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact87 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact89 : ¬(T2Space (sp1)) :=
  have _h190 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact90 : CompactSpace (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact91 : PreconnectedSpace (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact92 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h197 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact93 : ¬(DiscreteTopology (sp1)) :=
  have _h200 : Nonempty ℝ := condition47
  propLogic60 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact94 : ¬(Finite (sp1)) :=
  propLogic107 _ _ Shared00.fact104 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact95 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic81 _ _ _ _ fact85 Shared00.fact98 Shared00.fact102 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact19, fact21, fact9, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact19) (dec_false fact21) (dec_false fact9) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact8, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨Shared02.fact77, Shared02.fact73, Shared02.fact71, Shared02.fact67, Shared02.fact66, Shared02.fact70, Shared02.fact74, Shared02.fact65, fact28, fact29, Shared02.fact75, fact31, fact34, fact30, fact36, Shared02.fact64, Shared02.fact79, Shared02.fact78, Shared02.fact69, fact40, Shared02.fact76, fact35, Shared02.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false Shared02.fact77) (dec_false Shared02.fact73) (dec_false Shared02.fact71) (dec_false Shared02.fact67) (dec_false Shared02.fact66) (dec_false Shared02.fact70) (dec_true Shared02.fact74) (dec_true Shared02.fact65) (dec_true fact28) (dec_false fact29) (dec_true Shared02.fact75) (dec_true fact31) (dec_false fact34) (dec_true fact30) (dec_false fact36) (dec_true Shared02.fact64) (dec_true Shared02.fact79) (dec_true Shared02.fact78) (dec_false Shared02.fact69) (dec_false fact40) (dec_true Shared02.fact76) (dec_false fact35) (dec_false Shared02.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact80, realises3⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact41, fact42, fact43, fact44, fact45, fact46, fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact60, fact50, fact59, fact61, fact63, fact64, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact50) (dec_false fact59) (dec_false fact61) (dec_true fact63) (dec_false fact64) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact49, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact86, fact88, fact76, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact86) (dec_false fact88) (dec_false fact76) (dec_false fact89) (dec_true fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact75, realises12⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact115, Shared00.fact105, Shared00.fact100, Shared00.fact87, Shared00.fact86, Shared00.fact90, Shared00.fact99, Shared00.fact85, fact95, fact96, Shared00.fact106, Shared00.fact113, Shared00.fact107, Shared00.fact112, Shared00.fact98, Shared00.fact84, Shared00.fact117, Shared00.fact116, Shared00.fact89, Shared00.fact93, Shared00.fact111, Shared00.fact102, Shared00.fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact115) (dec_false Shared00.fact105) (dec_false Shared00.fact100) (dec_false Shared00.fact87) (dec_false Shared00.fact86) (dec_true Shared00.fact90) (dec_true Shared00.fact99) (dec_true Shared00.fact85) (dec_true fact95) (dec_false fact96) (dec_true Shared00.fact106) (dec_true Shared00.fact113) (dec_false Shared00.fact107) (dec_true Shared00.fact112) (dec_true Shared00.fact98) (dec_true Shared00.fact84) (dec_true Shared00.fact117) (dec_true Shared00.fact116) (dec_false Shared00.fact89) (dec_true Shared00.fact93) (dec_true Shared00.fact111) (dec_false Shared00.fact102) (dec_false Shared00.fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact118, realises27⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
