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
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RefinementOrder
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
public import TopologyByExample.Theorems.RightOrderTopologies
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
private noncomputable abbrev sp0 := (Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp1 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp4 := (ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)
private noncomputable abbrev sp5 := (Bool) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp6 := (Unit) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp7 := (Bool) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp8 := (Unit) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp9 := (ℕ) ⊕ (Topology.WithUpper ℕ)
private theorem fact0 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact1 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic161 _ _ _ _ Shared01.fact235 Shared01.fact236 Shared01.fact238 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ Shared01.fact220 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact5 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic53 _ _ fact4 («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
private theorem fact7 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ fact6 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact8 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ fact7 («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact9 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
private theorem fact10 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic27 _ _ fact9 («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact11 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
private theorem fact12 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic27 _ _ fact11 («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact13 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic53 _ _ fact6 («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact14 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic53 _ _ Shared01.fact220 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h24 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h24
private theorem fact16 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h25 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic158 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact17 : T0Space (sp2) :=
  propLogic27 _ _ Shared01.fact231 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact18 : ¬(T1Space (sp2)) :=
  have _h31 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact19 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact20 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic27 _ _ Shared01.fact228 («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h41 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic159 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic54 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h48 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact27 : ¬(T2Space (sp2)) :=
  have _h52 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ _ fact17 fact27 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact29 : ¬(CompactSpace (sp2)) :=
  propLogic53 _ _ Shared01.fact219 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact30 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic54 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact31 : PreconnectedSpace (sp2) :=
  propLogic7 _ _ fact30 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact32 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact33 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h65 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact34 : ¬(DiscreteTopology (sp2)) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp2)))
private theorem fact35 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ Shared01.fact219 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact36 : ¬(Finite (sp2)) :=
  propLogic53 _ _ fact35 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact37 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ fact4 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact38 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact7 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact39 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact9 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact40 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact11 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact6 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact42 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic53 _ _ Shared01.fact220 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h85 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact44 : T0Space (sp3) :=
  propLogic27 _ _ Shared01.fact231 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact45 : ¬(T1Space (sp3)) :=
  have _h91 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact47 : ¬(DiscreteTopology (sp3)) :=
  have _h96 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact48 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic44 _ _ _ _ fact40 fact44 fact47 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact49 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact50 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic27 _ _ Shared01.fact228 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h104 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact52 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
private theorem fact55 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic78 _ _ fact54 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h113 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic193 _ _ fact55 («conditional_rule.open-extension-not-cdh» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact57 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h117 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact57 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact59 : ¬(T2Space (sp3)) :=
  have _h121 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : CompactSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact61 : PreconnectedSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h128 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(Finite (sp3)) :=
  propLogic53 _ _ fact35 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic5 _ _ _ Shared01.fact231 Shared01.fact232 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact65 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ Shared01.fact227 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact67 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ Shared01.fact220 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
  propLogic44 _ _ _ _ fact11 Shared01.fact231 fact67 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers) :=
  propLogic47 _ _ _ Shared01.fact226 Shared01.fact220 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ Shared01.fact233 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic7 _ _ Shared00.fact230 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic24 _ _ _ Shared00.fact230 Shared00.fact247 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact74 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic44 _ _ _ _ fact71 Shared00.fact240 Shared00.fact239 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact75 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic24 _ _ _ Shared00.fact248 Shared00.fact247 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact77 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ Shared00.fact246 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact78 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact79 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact80 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic102 _ _ _ Shared02.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact81 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared02.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact82 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared02.fact62 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared02.fact36 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact84 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared02.fact82 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact85 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic102 _ _ _ Shared02.fact53 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact86 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ Shared01.fact267 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h179 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty (Topology.WithUpper ℝ) := by
  have h182 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h182
  have h183 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h182
    exact (inferInstance))
  let : Nonempty ℝ := h183
  have h181 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h182
    let h_nonempty := h183
    exact (inferInstance))
  exact h181
private theorem fact89 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h180 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition87
  have _h184 : Nonempty (Topology.WithUpper ℝ) := condition88
  propLogic107 _ _ _ Shared02.fact73 fact86 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact90 : T0Space (sp4) :=
  propLogic105 _ _ _ Shared02.fact79 Shared01.fact236 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact91 : ¬(T1Space (sp4)) :=
  propLogic113 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact93 : ¬(PreconnectedSpace (sp4)) :=
  have _h194 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition87
  have _h195 : Nonempty (Topology.WithUpper ℝ) := condition88
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic113 _ _ _ Shared01.fact274 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact93 fact94 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact96 : ¬(DiscreteTopology (sp4)) :=
  propLogic104 _ _ _ Shared02.fact63 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact93 fact96 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact98 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact69 Shared01.fact260 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact99 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic105 _ _ _ Shared02.fact75 Shared01.fact254 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact100 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic106 _ _ _ Shared02.fact71 Shared01.fact262 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact101 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic105 _ _ _ Shared02.fact77 Shared01.fact235 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact102 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic104 _ _ _ Shared02.fact60 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact103 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic66 _ _ fact102 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact104 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic113 _ _ _ Shared01.fact250 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact104 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact106 : ¬(T2Space (sp4)) :=
  propLogic113 _ _ _ Shared01.fact273 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact107 : ¬(CompactSpace (sp4)) :=
  propLogic104 _ _ _ Shared02.fact43 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact108 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic113 _ _ _ Shared01.fact269 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact109 : ¬(Finite (sp4)) :=
  propLogic104 _ _ _ Shared02.fact67 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic102 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact112 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact113 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact114 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nonempty ℕ := by
  have h240 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h240
  have h239 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h240
    exact (inferInstance))
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty (Topology.WithUpper ℕ) := by
  have h243 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h244 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h243
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h244
  have h242 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h243
    let h_nonempty := h244
    exact (inferInstance))
  exact h242
private theorem fact117 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h241 : Nonempty ℕ := condition115
  have _h245 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic134 _ _ _ _ _ Shared03.fact22 Shared03.fact28 Shared00.fact231 Shared00.fact245 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h248 : Nonempty ℕ := condition115
  have _h249 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic215 _ _ _ _ _ Shared03.fact54 Shared00.fact259 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact119 : T0Space (sp9) :=
  propLogic105 _ _ _ Shared03.fact48 Shared00.fact240 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact120 : ¬(T1Space (sp9)) :=
  propLogic113 _ _ _ Shared00.fact257 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic5 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp9)))
private theorem fact122 : ¬(PreconnectedSpace (sp9)) :=
  have _h259 : Nonempty ℕ := condition115
  have _h260 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact123 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic113 _ _ _ Shared00.fact260 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact124 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact122 fact123 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact125 : ¬(DiscreteTopology (sp9)) :=
  propLogic113 _ _ _ Shared00.fact239 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact126 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact122 fact125 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact127 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp9)) :=
  have _h270 : Nonempty ℕ := condition115
  have _h271 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic129 _ _ _ _ Shared03.fact22 Shared00.fact245 Shared00.fact243 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact128 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic113 _ _ _ Shared00.fact253 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact129 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h276 : Nonempty ℕ := condition115
  have _h277 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic109 _ _ _ _ Shared03.fact22 Shared00.fact248 Shared00.fact245 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact130 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic113 _ _ _ Shared00.fact255 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact131 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic121 _ _ _ _ _ _ _ Shared03.fact46 Shared00.fact254 Shared00.fact235 Shared00.fact239 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact132 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic113 _ _ _ Shared00.fact234 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic9 _ _ fact132 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact134 : ¬(T2Space (sp9)) :=
  propLogic113 _ _ _ Shared00.fact251 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact135 : ¬(CompactSpace (sp9)) :=
  propLogic104 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact136 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic113 _ _ _ Shared00.fact252 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact137 : ¬(Finite (sp9)) :=
  propLogic104 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic102 _ _ _ Shared03.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact139 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ Shared03.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact140 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ Shared03.fact67 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact141 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ Shared03.fact59 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact142 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ Shared03.fact83 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition143 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h307 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h307
  have h308 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h307
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h308
  have h306 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h307
    let h_infinite := h308
    exact (inferInstance))
  exact h306
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h309 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition143
  have _h310 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic134 _ _ _ _ _ Shared03.fact57 Shared03.fact64 Shared00.fact231 Shared00.fact245 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h313 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition143
  have _h314 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic215 _ _ _ _ _ Shared03.fact86 Shared00.fact259 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact146 : T0Space (sp1) :=
  propLogic105 _ _ _ Shared03.fact80 Shared00.fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact147 : ¬(T1Space (sp1)) :=
  propLogic113 _ _ _ Shared00.fact257 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact149 : ¬(PreconnectedSpace (sp1)) :=
  have _h324 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition143
  have _h325 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact150 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic113 _ _ _ Shared00.fact260 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact151 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact149 fact150 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact152 : ¬(DiscreteTopology (sp1)) :=
  propLogic113 _ _ _ Shared00.fact239 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact153 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact149 fact152 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact154 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h335 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition143
  have _h336 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic129 _ _ _ _ Shared03.fact57 Shared00.fact245 Shared00.fact243 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact155 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic113 _ _ _ Shared00.fact253 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact156 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h341 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition143
  have _h342 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic109 _ _ _ _ Shared03.fact57 Shared00.fact248 Shared00.fact245 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact157 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic113 _ _ _ Shared00.fact255 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact158 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic104 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact159 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic66 _ _ fact158 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact160 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic113 _ _ _ Shared00.fact234 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact160 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact162 : ¬(T2Space (sp1)) :=
  propLogic113 _ _ _ Shared00.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact163 : ¬(CompactSpace (sp1)) :=
  propLogic104 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact164 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic113 _ _ _ Shared00.fact252 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact165 : ¬(Finite (sp1)) :=
  propLogic104 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h363 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h362 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic110 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.RigidSpace Unit) Shared01.fact209 h363
  exact h362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h365 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h364 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic110 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.FiniteHomeomorphismGroup Unit) Shared01.fact198 h365
  exact h364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h367 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h366 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic110 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.CountableHomeomorphismGroup Unit) Shared01.fact194 h367
  exact h366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty Unit := by
  have h369 : Nonempty Unit := inferInstance
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h371 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h370 : Nonempty Unit := condition169
  have h372 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := condition170
  have h373 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0)))) := by
    clear * - h370 h372
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    let : Nonempty Unit := h370
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h372
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0))))
  have h368 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic134 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) Shared03.fact199 Shared03.fact193 Shared01.fact167 Shared01.fact202 h373
  exact h368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h375 : (((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h374 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic110 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared01.fact216 h375
  exact h374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h377 : (((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h376 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic110 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.CompactOpenHomeoGroup Unit) Shared01.fact181 h377
  exact h376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h379 : Nonempty Unit := condition169
  have h380 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := condition170
  have h381 : (((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit))) := by
    clear * - h379 h380
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    let : Nonempty Unit := h379
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h380
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)))
  have h378 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic215 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TotallyDisconnectedSpace Unit) Shared03.fact218 Shared01.fact217 h381
  exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h383 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h382 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact174 h383
  exact h382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(PreconnectedSpace (sp0)) := by
  have h386 : Nonempty Unit := condition169
  have h387 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := condition170
  have h388 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h386 h387
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    let : Nonempty Unit := h386
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h387
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h385 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h388
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(TotallySeparatedSpace (sp0)) := by
  have h390 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h389 : ¬(TotallySeparatedSpace (sp0)) := propLogic113 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TotallySeparatedSpace Unit) Shared01.fact218 h390
  exact h389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h391 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h384 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact176 fact177 h391
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(DiscreteTopology (sp0)) := by
  have h394 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h393 : ¬(DiscreteTopology (sp0)) := propLogic113 (DiscreteTopology (sp0)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (DiscreteTopology Unit) Shared01.fact192 h394
  exact h393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h395 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h392 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic92 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact176 fact179 h395
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h397 : (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h396 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic80 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) Shared03.fact205 Shared01.fact200 h397
  exact h396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h399 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h398 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic105 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.OpenOrbitsSpace Unit) Shared03.fact209 Shared01.fact207 h399
  exact h398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h401 : Nonempty Unit := condition169
  have h402 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := condition170
  have h403 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * - h401 h402
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    let : Nonempty Unit := h401
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h402
    exact («conditional_rule.sum-dn-hfpp-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h400 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic109 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared03.fact199 Shared03.fact206 Shared01.fact202 h403
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h405 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h404 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic113 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) Shared01.fact210 h405
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h407 : (((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ ((TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Unit)))
  have h406 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic222 (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.HasIsolatedPoint Unit) (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.RigidSpace Unit) (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologicalSpace.SeparableSpace Unit) Shared03.fact212 Shared01.fact190 Shared03.fact199 Shared01.fact202 Shared01.fact193 h407
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(CompletelyRegularSpace (sp0)) := by
  have h410 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h409 : ¬(CompletelyRegularSpace (sp0)) := propLogic113 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (CompletelyRegularSpace Unit) Shared01.fact189 h410
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h411 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h408 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact186 h411
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : T1Space (sp0) := by
  have h413 : ((T1Space (sp0)) ↔ (T1Space Unit) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space Unit) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h412 : T1Space (sp0) := propLogic105 (T1Space (sp0)) (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T1Space Unit) Shared03.fact216 Shared01.fact182 h413
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(T2Space (sp0)) := by
  have h415 : ((T2Space (sp0)) ↔ (T2Space Unit) ∧ (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space Unit) ∧ (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h414 : ¬(T2Space (sp0)) := propLogic113 (T2Space (sp0)) (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T2Space Unit) Shared01.fact211 h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(CompactSpace (sp0)) := by
  have h417 : ((CompactSpace (sp0)) ↔ (CompactSpace Unit) ∧ (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace Unit) ∧ (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h416 : ¬(CompactSpace (sp0)) := propLogic113 (CompactSpace (sp0)) (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (CompactSpace Unit) Shared01.fact180 h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h419 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h418 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic113 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologicalSpace.MetrizableSpace Unit) Shared01.fact206 h419
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(Finite (sp0)) := by
  have h421 : ((Finite (sp0)) ↔ (Finite Unit) ∧ (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite Unit) ∧ (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h420 : ¬(Finite (sp0)) := propLogic113 (Finite (sp0)) (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (Finite Unit) Shared01.fact196 h421
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : T0Space (sp0) := by
  have h423 : ((T0Space (sp0)) ↔ (T0Space Unit) ∧ (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space Unit) ∧ (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h422 : T0Space (sp0) := propLogic105 (T0Space (sp0)) (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T0Space Unit) Shared03.fact214 Shared01.fact183 h423
  exact h422
private theorem fact194 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact195 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ fact7 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact196 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RightOrderIntegers) :=
  propLogic15 _ _ _ Shared01.fact227 fact67 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nonempty Bool := by
  have h432 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h432
  have h431 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h432
    exact (inferInstance))
  exact h431
private theorem fact198 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h433 : Nonempty Bool := condition197
  have _h434 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact100 fact9 fact196 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact199 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h437 : Nonempty Bool := condition197
  have _h438 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact87 fact11 fact196 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact200 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ fact6 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact201 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic86 _ _ _ Shared01.fact220 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h446 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h446
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h445 : Nonempty Bool := condition197
  have _h447 : Nontrivial TopologyByExample.RightOrderIntegers := condition202
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact118 Shared01.fact225 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact204 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared03.fact114 Shared01.fact231 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact205 : ¬(T1Space (sp5)) :=
  propLogic91 _ _ _ Shared01.fact232 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ _ fact204 fact205 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact207 : ¬(PreconnectedSpace (sp5)) :=
  have _h457 : Nonempty Bool := condition197
  have _h458 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact208 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic91 _ _ _ Shared01.fact234 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact209 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact207 fact208 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact210 : ¬(DiscreteTopology (sp5)) :=
  propLogic91 _ _ _ fact67 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact211 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact207 fact210 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact212 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic19 _ _ _ Shared03.fact102 Shared01.fact228 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact213 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic95 _ _ _ Shared03.fact108 fact66 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact214 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic100 _ _ _ Shared03.fact103 Shared01.fact230 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact215 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact68 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact216 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h476 : Nonempty Bool := condition197
  have _h477 : Nontrivial TopologyByExample.RightOrderIntegers := condition202
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact112 fact55 Shared03.fact118 Shared01.fact225 fact54 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact217 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic91 _ _ _ Shared01.fact224 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact218 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact217 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact219 : ¬(T2Space (sp5)) :=
  propLogic91 _ _ _ Shared01.fact233 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact220 : ¬(CompactSpace (sp5)) :=
  propLogic91 _ _ _ Shared01.fact219 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact221 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic91 _ _ _ fact70 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact222 : ¬(Finite (sp5)) :=
  propLogic91 _ _ _ fact35 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact223 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic110 _ _ _ fact4 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact224 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ fact7 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact225 : TopologyByExample.CountableHomeomorphismGroup (sp6) :=
  have _h496 : Nonempty Unit := condition169
  have _h497 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact201 fact9 fact196 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact226 : TopologyByExample.AbelianHomeomorphismGroup (sp6) :=
  have _h500 : Nonempty Unit := condition169
  have _h501 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact193 fact11 fact196 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact227 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ fact6 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact228 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact220 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact229 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h508 : Nonempty Unit := condition169
  have _h509 : Nontrivial TopologyByExample.RightOrderIntegers := condition202
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared01.fact225 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact230 : T0Space (sp6) :=
  propLogic105 _ _ _ Shared03.fact214 Shared01.fact231 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact231 : ¬(T1Space (sp6)) :=
  propLogic113 _ _ _ Shared01.fact232 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ _ fact230 fact231 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact233 : ¬(PreconnectedSpace (sp6)) :=
  have _h519 : Nonempty Unit := condition169
  have _h520 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact234 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact234 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact235 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact233 fact234 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact236 : ¬(DiscreteTopology (sp6)) :=
  propLogic113 _ _ _ fact67 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact237 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact233 fact236 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact238 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic80 _ _ _ Shared03.fact205 Shared01.fact228 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact239 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic105 _ _ _ Shared03.fact209 fact66 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact240 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h534 : Nonempty Unit := condition169
  have _h535 : Nonempty TopologyByExample.RightOrderIntegers := condition15
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 fact196 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact241 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic113 _ _ _ fact68 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact242 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h540 : Nonempty Unit := condition169
  have _h541 : Nontrivial TopologyByExample.RightOrderIntegers := condition202
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact212 fact55 Shared03.fact218 Shared01.fact225 fact54 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact243 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact224 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact244 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact243 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact245 : ¬(T2Space (sp6)) :=
  propLogic113 _ _ _ Shared01.fact233 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact246 : ¬(CompactSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact219 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact247 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic113 _ _ _ fact70 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact248 : ¬(Finite (sp6)) :=
  propLogic113 _ _ _ fact35 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact249 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact250 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h558 : Nonempty Bool := condition197
  have _h559 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic198 _ _ _ _ _ Shared03.fact93 Shared03.fact99 Shared00.fact237 Shared00.fact245 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact251 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h562 : Nonempty Bool := condition197
  have _h563 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact100 Shared00.fact238 Shared00.fact245 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact252 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h566 : Nonempty Bool := condition197
  have _h567 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact87 fact71 Shared00.fact245 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact253 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h570 : Nonempty Bool := condition197
  have _h571 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic127 _ _ _ _ _ Shared03.fact93 Shared03.fact117 Shared00.fact258 Shared00.fact245 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact254 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h574 : Nonempty Bool := condition197
  have _h575 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact94 Shared00.fact231 Shared00.fact245 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h578 : Nonempty Bool := condition197
  have _h579 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic220 _ _ _ _ _ Shared03.fact118 Shared00.fact259 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact256 : T0Space (sp7) :=
  propLogic95 _ _ _ Shared03.fact114 Shared00.fact240 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact257 : ¬(T1Space (sp7)) :=
  propLogic91 _ _ _ Shared00.fact257 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact258 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact259 : ¬(PreconnectedSpace (sp7)) :=
  have _h589 : Nonempty Bool := condition197
  have _h590 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact260 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact260 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact261 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact259 fact260 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact262 : ¬(DiscreteTopology (sp7)) :=
  propLogic91 _ _ _ Shared00.fact239 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact263 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact259 fact262 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact264 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  have _h600 : Nonempty Bool := condition197
  have _h601 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic129 _ _ _ _ Shared03.fact93 Shared00.fact245 Shared00.fact243 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact265 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact253 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact266 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h606 : Nonempty Bool := condition197
  have _h607 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic109 _ _ _ _ Shared03.fact93 Shared00.fact248 Shared00.fact245 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact267 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact255 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact268 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic164 _ _ _ _ _ _ _ Shared03.fact111 Shared00.fact254 Shared00.fact235 Shared00.fact239 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact269 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact234 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact269 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact271 : ¬(T2Space (sp7)) :=
  propLogic91 _ _ _ Shared00.fact251 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact272 : CompactSpace (sp7) :=
  propLogic95 _ _ _ Shared03.fact92 Shared00.fact229 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact252 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact274 : ¬(Finite (sp7)) :=
  propLogic91 _ _ _ Shared00.fact242 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact275 : TopologyByExample.RigidSpace (sp8) :=
  propLogic223 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact199 Shared00.fact245 Shared03.fact192 Shared00.fact230 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact276 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h628 : Nonempty Unit := condition169
  have _h629 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic195 _ _ _ _ _ Shared03.fact199 Shared03.fact204 Shared00.fact237 Shared00.fact245 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact277 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h632 : Nonempty Unit := condition169
  have _h633 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact201 Shared00.fact238 Shared00.fact245 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact278 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h636 : Nonempty Unit := condition169
  have _h637 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact193 fact71 Shared00.fact245 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact279 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h640 : Nonempty Unit := condition169
  have _h641 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic196 _ _ _ _ _ Shared03.fact199 Shared03.fact217 Shared00.fact258 Shared00.fact245 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact280 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h644 : Nonempty Unit := condition169
  have _h645 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact197 Shared00.fact231 Shared00.fact245 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact281 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h648 : Nonempty Unit := condition169
  have _h649 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic215 _ _ _ _ _ Shared03.fact218 Shared00.fact259 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact282 : T0Space (sp8) :=
  propLogic105 _ _ _ Shared03.fact214 Shared00.fact240 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact283 : ¬(T1Space (sp8)) :=
  propLogic113 _ _ _ Shared00.fact257 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact284 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic5 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact285 : ¬(PreconnectedSpace (sp8)) :=
  have _h659 : Nonempty Unit := condition169
  have _h660 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact260 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact287 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact285 fact286 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact288 : ¬(DiscreteTopology (sp8)) :=
  propLogic113 _ _ _ Shared00.fact239 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact289 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact285 fact288 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact290 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h670 : Nonempty Unit := condition169
  have _h671 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic129 _ _ _ _ Shared03.fact199 Shared00.fact245 Shared00.fact243 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact291 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact253 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact292 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h676 : Nonempty Unit := condition169
  have _h677 : Nonempty (Topology.WithUpper ℕ) := condition116
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 Shared00.fact245 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact293 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact255 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic121 _ _ _ _ _ _ _ Shared03.fact211 Shared00.fact254 Shared00.fact235 Shared00.fact239 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact295 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact234 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact296 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact295 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact297 : ¬(T2Space (sp8)) :=
  propLogic113 _ _ _ Shared00.fact251 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact298 : CompactSpace (sp8) :=
  propLogic105 _ _ _ Shared03.fact196 Shared00.fact229 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact299 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic113 _ _ _ Shared00.fact252 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact300 : ¬(Finite (sp8)) :=
  propLogic113 _ _ _ Shared00.fact242 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
-- 00000010001101000001000: right-order-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ))) ∧ (¬(T1Space (Topology.WithUpper ℝ))) ∧ (¬(T2Space (Topology.WithUpper ℝ))) ∧ (¬(CompactSpace (Topology.WithUpper ℝ))) ∧ (PreconnectedSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℝ))) ∧ (¬(Finite (Topology.WithUpper ℝ))) := ⟨Shared01.fact270, Shared01.fact259, Shared01.fact256, Shared01.fact239, Shared01.fact258, Shared01.fact237, Shared01.fact255, fact0, fact1, fact2, Shared01.fact260, Shared01.fact254, Shared01.fact262, Shared01.fact235, Shared01.fact243, fact3, Shared01.fact272, Shared01.fact273, Shared01.fact242, Shared01.fact252, Shared01.fact269, Shared01.fact238, Shared01.fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Topology.WithUpper ℝ) = (fun i ↦ (535616 : Nat).testBit i.val) :=
  Core.mk_realises 535616 (dec_false Shared01.fact270) (dec_false Shared01.fact259) (dec_false Shared01.fact256) (dec_false Shared01.fact239) (dec_false Shared01.fact258) (dec_false Shared01.fact237) (dec_true Shared01.fact255) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true Shared01.fact260) (dec_true Shared01.fact254) (dec_false Shared01.fact262) (dec_true Shared01.fact235) (dec_false Shared01.fact243) (dec_false fact3) (dec_false Shared01.fact272) (dec_false Shared01.fact273) (dec_false Shared01.fact242) (dec_true Shared01.fact252) (dec_false Shared01.fact269) (dec_false Shared01.fact238) (dec_false Shared01.fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (535616 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℝ), inferInstance, Shared01.fact236, realises2⟩
-- 00110000001010000001000: closed-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact5, fact8, fact10, fact12, fact13, fact14, fact16, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact28, fact18, fact27, fact29, fact31, fact32, fact34, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (529420 : Nat).testBit i.val) :=
  Core.mk_realises 529420 (dec_false fact5) (dec_false fact8) (dec_true fact10) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact28) (dec_false fact18) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact34) (dec_false fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529420 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact17, realises30⟩
-- 00110000001010000011000: open-extension(right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)))) := ⟨fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact46, fact48, fact49, fact50, fact51, fact52, fact53, fact56, fact58, fact45, fact59, fact60, fact61, fact62, fact47, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (791564 : Nat).testBit i.val) :=
  Core.mk_realises 791564 (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact56) (dec_false fact58) (dec_false fact45) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_false fact47) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791564 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RightOrderIntegers)), inferInstance, fact44, realises31⟩
-- 00110010011100000001000: right-order-integers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RightOrderIntegers)) ∧ (¬(T1Space TopologyByExample.RightOrderIntegers)) ∧ (¬(T2Space TopologyByExample.RightOrderIntegers)) ∧ (¬(CompactSpace TopologyByExample.RightOrderIntegers)) ∧ (PreconnectedSpace TopologyByExample.RightOrderIntegers) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers)) ∧ (¬(DiscreteTopology TopologyByExample.RightOrderIntegers)) ∧ (¬(Finite TopologyByExample.RightOrderIntegers)) := ⟨fact4, fact7, fact9, fact11, fact6, Shared01.fact220, Shared01.fact227, fact64, fact65, Shared01.fact226, Shared01.fact228, fact66, Shared01.fact230, fact68, fact54, fact69, Shared01.fact232, Shared01.fact233, Shared01.fact219, Shared01.fact225, fact70, fact67, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.RightOrderIntegers) = (fun i ↦ (527948 : Nat).testBit i.val) :=
  Core.mk_realises 527948 (dec_false fact4) (dec_false fact7) (dec_true fact9) (dec_true fact11) (dec_false fact6) (dec_false Shared01.fact220) (dec_true Shared01.fact227) (dec_false fact64) (dec_false fact65) (dec_true Shared01.fact226) (dec_true Shared01.fact228) (dec_true fact66) (dec_false Shared01.fact230) (dec_false fact68) (dec_false fact54) (dec_false fact69) (dec_false Shared01.fact232) (dec_false Shared01.fact233) (dec_false Shared01.fact219) (dec_true Shared01.fact225) (dec_false fact70) (dec_false fact67) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527948 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RightOrderIntegers), inferInstance, Shared01.fact231, realises32⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨Shared00.fact230, Shared00.fact237, Shared00.fact238, fact71, Shared00.fact258, Shared00.fact231, fact72, fact73, fact74, fact75, Shared00.fact243, Shared00.fact253, Shared00.fact248, Shared00.fact255, Shared00.fact236, fact76, Shared00.fact257, Shared00.fact251, Shared00.fact229, fact79, Shared00.fact252, Shared00.fact239, Shared00.fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true Shared00.fact230) (dec_true Shared00.fact237) (dec_true Shared00.fact238) (dec_true fact71) (dec_true Shared00.fact258) (dec_true Shared00.fact231) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false Shared00.fact243) (dec_false Shared00.fact253) (dec_true Shared00.fact248) (dec_false Shared00.fact255) (dec_false Shared00.fact236) (dec_false fact76) (dec_false Shared00.fact257) (dec_false Shared00.fact251) (dec_true Shared00.fact229) (dec_true fact79) (dec_false Shared00.fact252) (dec_false Shared00.fact239) (dec_false Shared00.fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, Shared00.fact240, realises49⟩
-- 00000000001101100000000: sum(baire-metric-c, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact89, fact92, fact95, fact97, fact98, fact99, fact100, fact101, fact103, fact105, fact91, fact106, fact107, fact93, fact108, fact96, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (27648 : Nat).testBit i.val) :=
  Core.mk_realises 27648 (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact89) (dec_false fact92) (dec_false fact95) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_true fact101) (dec_true fact103) (dec_false fact105) (dec_false fact91) (dec_false fact106) (dec_false fact107) (dec_false fact93) (dec_false fact108) (dec_false fact96) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (27648 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact90, realises111⟩
-- 00000100000010000000000: sum(discrete-naturals, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact110, fact111, fact112, fact113, fact114, fact117, fact118, fact121, fact124, fact126, fact127, fact128, fact129, fact130, fact131, fact133, fact120, fact134, fact135, fact122, fact136, fact125, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact117) (dec_false fact118) (dec_false fact121) (dec_false fact124) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_false fact120) (dec_false fact134) (dec_false fact135) (dec_false fact122) (dec_false fact136) (dec_false fact125) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact119, realises126⟩
-- 00000100000010100000000: sum(discrete-ordinal-limit-successors, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact138, fact139, fact140, fact141, fact142, fact144, fact145, fact148, fact151, fact153, fact154, fact155, fact156, fact157, fact159, fact161, fact147, fact162, fact163, fact149, fact164, fact152, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (20512 : Nat).testBit i.val) :=
  Core.mk_realises 20512 (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact144) (dec_false fact145) (dec_false fact148) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_true fact159) (dec_false fact161) (dec_false fact147) (dec_false fact162) (dec_false fact163) (dec_false fact149) (dec_false fact164) (dec_false fact152) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact146, realises130⟩
-- 00010000001110001000000: sum(one-point-space, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact166, fact167, fact168, fact171, fact172, fact173, fact174, fact175, fact178, fact180, fact181, fact182, fact183, fact184, fact185, fact187, fact188, fact189, fact190, fact176, fact191, fact179, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (72712 : Nat).testBit i.val) :=
  Core.mk_realises 72712 (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact178) (dec_false fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact176) (dec_false fact191) (dec_false fact179) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72712 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact193, realises165⟩
-- 00110000001100000000000: sum(finite-discrete, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact194, fact195, fact198, fact199, fact200, fact201, fact203, fact206, fact209, fact211, fact212, fact213, fact214, fact215, fact216, fact218, fact205, fact219, fact220, fact207, fact221, fact210, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (3084 : Nat).testBit i.val) :=
  Core.mk_realises 3084 (dec_false fact194) (dec_false fact195) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact203) (dec_false fact206) (dec_false fact209) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact205) (dec_false fact219) (dec_false fact220) (dec_false fact207) (dec_false fact221) (dec_false fact210) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3084 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact204, realises170⟩
-- 00110000001110000000000: sum(one-point-space, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact232, fact235, fact237, fact238, fact239, fact240, fact241, fact242, fact244, fact231, fact245, fact246, fact233, fact247, fact236, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (7180 : Nat).testBit i.val) :=
  Core.mk_realises 7180 (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact232) (dec_false fact235) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_false fact231) (dec_false fact245) (dec_false fact246) (dec_false fact233) (dec_false fact247) (dec_false fact236) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7180 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact230, realises172⟩
-- 01111100000010000010000: sum(finite-discrete, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Bool) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact258, fact261, fact263, fact264, fact265, fact266, fact267, fact268, fact270, fact257, fact271, fact272, fact259, fact273, fact262, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((Bool) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266302 : Nat).testBit i.val) :=
  Core.mk_realises 266302 (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact258) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact270) (dec_false fact257) (dec_false fact271) (dec_true fact272) (dec_false fact259) (dec_false fact273) (dec_false fact262) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266302 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact256, realises179⟩
-- 11111100000010000010000: sum(one-point-space, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact284, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact296, fact283, fact297, fact298, fact285, fact299, fact288, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266303 : Nat).testBit i.val) :=
  Core.mk_realises 266303 (dec_true fact275) (dec_true fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_false fact284) (dec_false fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact283) (dec_false fact297) (dec_true fact298) (dec_false fact285) (dec_false fact299) (dec_false fact288) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266303 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact282, realises182⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
