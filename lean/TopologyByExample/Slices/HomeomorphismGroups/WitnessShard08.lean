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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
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
  propLogic108 _ _ Shared01.fact64 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact60 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact58 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact55 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact54 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact56 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic102 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp2) :=
  propLogic21 _ _ Shared01.fact67 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp2)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic21 _ _ Shared01.fact62 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic104 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact17 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
private theorem fact18 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h40 : Nonempty ℚ := condition6
  propLogic134 _ _ fact17 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact19 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h44 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact19 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact21 : ¬(T2Space (sp2)) :=
  have _h48 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact22 : CompactSpace (sp2) :=
  propLogic104 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact23 : PreconnectedSpace (sp2) :=
  propLogic104 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact24 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h55 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact25 : ¬(DiscreteTopology (sp2)) :=
  have _h58 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact26 : ¬(Finite (sp2)) :=
  propLogic108 _ _ Shared01.fact59 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic108 _ _ Shared00.fact116 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ Shared00.fact106 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ Shared00.fact101 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ Shared00.fact88 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic108 _ _ Shared00.fact87 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic21 _ _ Shared00.fact91 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty ℝ := by
  have h75 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h75
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h76 : Nonempty ℝ := condition33
  propLogic102 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact35 : T0Space (sp0) :=
  propLogic21 _ _ Shared00.fact119 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact36 : ¬(T1Space (sp0)) :=
  have _h82 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact38 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic21 _ _ Shared00.fact107 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h92 : Nonempty ℝ := condition33
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic104 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h99 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact45 : ¬(T2Space (sp0)) :=
  have _h103 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact35 fact45 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact47 : ¬(CompactSpace (sp0)) :=
  propLogic108 _ _ Shared00.fact90 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact48 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic104 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact49 : PreconnectedSpace (sp0) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact50 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic8 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h116 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact52 : ¬(DiscreteTopology (sp0)) :=
  propLogic8 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact53 : ¬(Finite (sp0)) :=
  propLogic108 _ _ Shared00.fact105 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic108 _ _ Shared00.fact116 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ Shared00.fact106 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ Shared00.fact101 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ Shared00.fact88 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic108 _ _ Shared00.fact87 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic21 _ _ Shared00.fact91 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h134 : Nonempty ℝ := condition33
  propLogic102 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact61 : T0Space (sp1) :=
  propLogic21 _ _ Shared00.fact119 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact62 : ¬(T1Space (sp1)) :=
  have _h140 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact61 fact62 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact65 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic21 _ _ Shared00.fact107 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact67 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h150 : Nonempty ℝ := condition33
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact68 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic104 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact69 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact67 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact70 : SecondCountableTopology ℝ :=
  propLogic0 _ _ Shared00.fact104 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
private theorem fact71 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h161 : Nonempty ℝ := condition33
  propLogic134 _ _ fact71 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact73 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h165 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact73 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact75 : ¬(T2Space (sp1)) :=
  have _h169 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact76 : CompactSpace (sp1) :=
  propLogic104 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact77 : PreconnectedSpace (sp1) :=
  propLogic104 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact78 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h176 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact79 : ¬(DiscreteTopology (sp1)) :=
  have _h179 : Nonempty ℝ := condition33
  propLogic64 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact80 : ¬(Finite (sp1)) :=
  propLogic108 _ _ Shared00.fact105 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact81 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact82 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic139 _ _ _ _ fact71 Shared00.fact99 Shared00.fact103 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
private theorem fact83 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h186 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h185 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic105 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared03.fact85 fact83 Shared03.fact100 h186
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h188 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h187 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared03.fact82 Shared03.fact91 h188
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h190 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h189 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic106 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact83 Shared03.fact82 Shared03.fact90 h190
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h192 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h191 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic106 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact83 Shared03.fact82 Shared03.fact90 h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h194 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h193 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic33 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared03.fact86 fact83 Shared03.fact89 h194
  exact h193
private theorem fact89 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h197 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h196 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic35 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact89 Shared03.fact96 h197
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h198 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h195 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared03.fact82 fact90 h198
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h201 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h200 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic4 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared03.fact99 h201
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h202 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h199 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic4 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact92 h202
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h204 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h203 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic8 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact90 h204
  exact h203
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact18, fact20, fact9, fact21, fact22, fact23, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact9) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact8, realises1⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact34, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact46, fact36, fact45, fact47, fact49, fact50, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact34) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact36) (dec_false fact45) (dec_false fact47) (dec_true fact49) (dec_false fact50) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact35, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact72, fact74, fact62, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact72) (dec_false fact74) (dec_false fact62) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact61, realises12⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact116, Shared00.fact106, Shared00.fact101, Shared00.fact88, Shared00.fact87, Shared00.fact91, Shared00.fact100, Shared00.fact86, fact81, fact82, Shared00.fact107, Shared00.fact114, Shared00.fact108, Shared00.fact113, Shared00.fact99, Shared00.fact85, Shared00.fact118, Shared00.fact117, Shared00.fact90, Shared00.fact94, Shared00.fact112, Shared00.fact103, Shared00.fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact116) (dec_false Shared00.fact106) (dec_false Shared00.fact101) (dec_false Shared00.fact88) (dec_false Shared00.fact87) (dec_true Shared00.fact91) (dec_true Shared00.fact100) (dec_true Shared00.fact86) (dec_true fact81) (dec_false fact82) (dec_true Shared00.fact107) (dec_true Shared00.fact114) (dec_false Shared00.fact108) (dec_true Shared00.fact113) (dec_true Shared00.fact99) (dec_true Shared00.fact85) (dec_true Shared00.fact118) (dec_true Shared00.fact117) (dec_false Shared00.fact90) (dec_true Shared00.fact94) (dec_true Shared00.fact112) (dec_false Shared00.fact103) (dec_false Shared00.fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact119, realises27⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared03.fact101, Shared03.fact94, Shared03.fact88, fact83, Shared03.fact102, fact84, Shared03.fact84, fact85, fact86, Shared03.fact83, Shared03.fact95, Shared03.fact85, Shared03.fact97, fact87, fact88, fact91, Shared03.fact91, fact90, Shared03.fact92, fact93, fact94, Shared03.fact90, Shared03.fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared03.fact101) (dec_false Shared03.fact94) (dec_false Shared03.fact88) (dec_true fact83) (dec_false Shared03.fact102) (dec_false fact84) (dec_true Shared03.fact84) (dec_false fact85) (dec_false fact86) (dec_true Shared03.fact83) (dec_true Shared03.fact95) (dec_true Shared03.fact85) (dec_false Shared03.fact97) (dec_false fact87) (dec_false fact88) (dec_false fact91) (dec_false Shared03.fact91) (dec_false fact90) (dec_false Shared03.fact92) (dec_true fact93) (dec_false fact94) (dec_false Shared03.fact90) (dec_false Shared03.fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared03.fact82, realises76⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
