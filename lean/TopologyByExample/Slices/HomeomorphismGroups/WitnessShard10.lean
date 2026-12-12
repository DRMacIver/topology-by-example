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
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealLayeredSpace
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.GenericPoints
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
import TopologyByExample.Theorems.RealEmbeddings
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp1 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp4 := (ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp5 := (Bool) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp6 := (ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic4 _ _ Shared02.fact213 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic43 _ _ fact0 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact3 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact2 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic13 _ _ _ Shared02.fact210 Shared02.fact231 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact6 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ Shared02.fact231 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact9 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic43 _ _ Shared02.fact213 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty ℚ := by
  have h20 : Nonempty ℚ := inferInstance
  exact h20
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h21 : Nonempty ℚ := condition10
  propLogic154 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact12 : T0Space (sp7) :=
  propLogic26 _ _ Shared02.fact230 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact13 : ¬(T1Space (sp7)) :=
  have _h27 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic26 _ _ Shared02.fact218 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact18 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  have _h37 : Nonempty ℚ := condition10
  propLogic155 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact19 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic42 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact20 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact21 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h44 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact22 : ¬(T2Space (sp7)) :=
  have _h48 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ _ fact12 fact22 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp7)))
private theorem fact24 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ Shared02.fact212 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact25 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact26 : PreconnectedSpace (sp7) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact27 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp7)))
private theorem fact28 : ¬(WeaklyLocallyCompactSpace (sp7)) :=
  propLogic43 _ _ Shared02.fact211 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact29 : ¬(DiscreteTopology (sp7)) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp7)))
private theorem fact30 : ¬(Finite ℚ) :=
  propLogic4 _ _ Shared02.fact213 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact31 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact30 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic43 _ _ fact0 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic43 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic43 _ _ fact2 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic43 _ _ fact6 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic43 _ _ Shared02.fact231 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact37 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic43 _ _ Shared02.fact213 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h80 : Nonempty ℚ := condition10
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact39 : T0Space (sp8) :=
  propLogic26 _ _ Shared02.fact230 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact40 : ¬(T1Space (sp8)) :=
  have _h86 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact44 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic26 _ _ Shared02.fact218 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact45 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  have _h96 : Nonempty ℚ := condition10
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact46 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact47 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h103 : Nonempty ℚ := condition10
  propLogic190 _ _ Shared02.fact227 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact49 : ¬(CompletelyRegularSpace (sp8)) :=
  have _h107 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact51 : ¬(T2Space (sp8)) :=
  have _h111 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact52 : CompactSpace (sp8) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact53 : PreconnectedSpace (sp8) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact54 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h118 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact55 : ¬(DiscreteTopology (sp8)) :=
  have _h121 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact56 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact30 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact57 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic22 _ _ _ Shared02.fact214 fact2 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (ℚ)))
private theorem fact59 : CompletelyRegularSpace ℚ :=
  propLogic0 _ _ Shared02.fact209 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
private theorem fact60 : ZeroDimensionalSpace ℚ :=
  propLogic19 _ _ _ Shared02.fact214 fact59 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
private theorem fact61 : ¬(IndiscreteTopology ℚ) :=
  propLogic4 _ _ Shared02.fact212 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact62 : ¬(PreconnectedSpace ℚ) :=
  propLogic3 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem fact63 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared01.fact247 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared01.fact237 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared01.fact232 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared01.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic204 _ _ Shared01.fact220 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact68 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact240 Shared01.fact240 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact69 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact242 Shared01.fact242 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact70 : T2Space (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact249 Shared01.fact249 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic74 _ _ _ _ fact68 fact69 fact70 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact72 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact73 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact74 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition75 : Nonempty ℝ := by
  have h159 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h159
private theorem fact76 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h160 : Nonempty ℝ := condition75
  have _h161 : Nonempty ℝ := condition75
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact77 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ Shared01.fact253 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic90 _ _ _ fact76 fact77 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact79 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic91 _ _ _ fact76 fact79 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic206 _ _ Shared01.fact238 Shared01.fact238 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact82 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact245 Shared01.fact245 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact83 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic207 _ _ Shared01.fact239 Shared01.fact239 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact84 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact244 Shared01.fact244 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact85 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact86 : T1Space (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact250 Shared01.fact250 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact87 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ Shared01.fact223 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact88 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact243 Shared01.fact243 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact89 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic205 _ _ Shared01.fact236 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact90 : T0Space (ℝ ⊕ ℝ) :=
  propLogic32 _ _ Shared01.fact251 Shared01.fact251 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
private theorem fact91 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic99 _ _ _ Shared03.fact292 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (sp8)))
private theorem fact92 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared03.fact289 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact93 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact95 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact96 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic107 _ _ _ fact37 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact97 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ Shared02.fact223 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
private theorem fact98 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic17 _ _ _ fact60 fact97 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
private theorem fact99 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic43 _ _ fact98 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty ℕ := by
  have h208 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h208
  have h207 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h208
    exact (inferInstance))
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty (sp8) := by
  have h210 : Nonempty (sp8) := inferInstance
  exact h210
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h209 : Nonempty ℕ := condition100
  have _h211 : Nonempty (sp8) := condition101
  propLogic208 _ _ _ Shared02.fact140 fact99 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (sp8)))
private theorem fact103 : T0Space (sp6) :=
  propLogic102 _ _ _ Shared03.fact279 fact39 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (sp8)))
private theorem fact104 : ¬(T1Space (sp6)) :=
  propLogic110 _ _ _ fact40 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (sp8)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact106 : ¬(PreconnectedSpace (sp6)) :=
  have _h221 : Nonempty ℕ := condition100
  have _h222 : Nonempty (sp8) := condition101
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (sp8)))
private theorem fact107 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h226 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
private theorem fact108 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic110 _ _ _ fact107 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (sp8)))
private theorem fact109 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact106 fact108 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact110 : ¬(DiscreteTopology (sp6)) :=
  propLogic110 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact111 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact106 fact110 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact112 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact138 fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact113 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic110 _ _ _ fact45 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact114 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  have _h240 : Nonempty ℚ := condition10
  propLogic43 _ _ Shared02.fact219 («conditional_rule.open-extension-has-isolated-point» (X := (ℚ)))
private theorem fact115 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h242 : Nonempty ℕ := condition100
  have _h243 : Nonempty (sp8) := condition101
  propLogic106 _ _ _ _ Shared03.fact273 fact46 fact114 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (sp8)))
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic110 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (sp8)))
private theorem fact117 : FirstCountableTopology ℚ :=
  propLogic1 _ _ Shared02.fact224 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
private theorem fact118 : SecondCountableTopology ℚ :=
  propLogic44 _ _ _ Shared02.fact214 fact117 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
private theorem fact119 : SecondCountableTopology (sp8) :=
  propLogic26 _ _ fact118 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact120 : Countable (sp8) :=
  propLogic26 _ _ Shared02.fact214 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic117 _ _ _ _ _ _ _ Shared02.fact146 fact119 fact120 fact55 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact122 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic110 _ _ _ fact49 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (sp8)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact124 : ¬(T2Space (sp6)) :=
  propLogic110 _ _ _ fact51 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (sp8)))
private theorem fact125 : ¬(CompactSpace (sp6)) :=
  propLogic101 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (sp8)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic110 _ _ _ fact54 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (sp8)))
private theorem fact127 : ¬(Finite (sp6)) :=
  propLogic101 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (sp8)))
private theorem fact128 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic93 _ _ _ Shared03.fact122 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact130 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact131 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact132 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact36 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact133 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic81 _ _ _ fact37 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact134 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ Shared03.fact1 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty Bool := by
  have h285 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h285
  have h284 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h285
    exact (inferInstance))
  exact h284
private theorem fact136 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h286 : Nonempty Bool := condition135
  have _h287 : Nonempty (sp8) := condition101
  propLogic209 _ _ _ fact134 fact99 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Bool)) (Y := (sp8)))
private theorem fact137 : T0Space (sp5) :=
  propLogic85 _ _ _ Shared03.fact3 fact39 («conditional_rule.sum-t0» (X := (Bool)) (Y := (sp8)))
private theorem fact138 : ¬(T1Space (sp5)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-t1» (X := (Bool)) (Y := (sp8)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ _ fact137 fact138 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact140 : ¬(PreconnectedSpace (sp5)) :=
  have _h297 : Nonempty Bool := condition135
  have _h298 : Nonempty (sp8) := condition101
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (sp8)))
private theorem fact141 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic83 _ _ _ fact107 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (sp8)))
private theorem fact142 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact140 fact141 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact143 : ¬(DiscreteTopology (sp5)) :=
  propLogic83 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact144 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact140 fact143 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact145 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic14 _ _ _ Shared03.fact119 fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact146 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic83 _ _ _ fact45 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact147 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h312 : Nonempty Bool := condition135
  have _h313 : Nonempty (sp8) := condition101
  propLogic106 _ _ _ _ Shared03.fact1 fact46 fact114 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (sp8)))
private theorem fact148 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic83 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (sp8)))
private theorem fact149 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic160 _ _ _ _ _ _ _ Shared03.fact40 fact119 fact120 fact55 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact150 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic83 _ _ _ fact49 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (sp8)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact152 : ¬(T2Space (sp5)) :=
  propLogic83 _ _ _ fact51 («conditional_rule.sum-t2» (X := (Bool)) (Y := (sp8)))
private theorem fact153 : CompactSpace (sp5) :=
  propLogic85 _ _ _ Shared03.fact9 fact52 («conditional_rule.sum-compact» (X := (Bool)) (Y := (sp8)))
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic83 _ _ _ fact54 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (sp8)))
private theorem fact155 : ¬(Finite (sp5)) :=
  propLogic83 _ _ _ fact56 («conditional_rule.sum-finite» (X := (Bool)) (Y := (sp8)))
private theorem fact156 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ _ Shared00.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact157 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact158 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact159 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact129 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact160 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact161 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic81 _ _ _ fact37 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h345 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h345
  have h346 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h345
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h346
  have h344 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h345
    let h_infinite := h346
    exact (inferInstance))
  exact h344
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h347 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h348 : Nonempty (sp8) := condition101
  propLogic209 _ _ _ Shared00.fact143 fact99 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact164 : T0Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact150 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact165 : ¬(T1Space (sp0)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact166 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact167 : ¬(PreconnectedSpace (sp0)) :=
  have _h358 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h359 : Nonempty (sp8) := condition101
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact168 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact107 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact169 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact167 fact168 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact170 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact171 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ fact167 fact170 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact172 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic14 _ _ _ Shared00.fact140 fact44 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact173 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ fact45 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact174 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h373 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h374 : Nonempty (sp8) := condition101
  propLogic106 _ _ _ _ Shared00.fact127 fact46 fact114 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact175 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic83 _ _ _ fact47 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact176 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact177 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic53 _ _ fact176 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact178 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic83 _ _ _ fact49 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact180 : ¬(T2Space (sp0)) :=
  propLogic83 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact181 : ¬(CompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact182 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic83 _ _ _ fact54 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact183 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ Shared00.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact184 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic93 _ _ _ Shared03.fact42 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact185 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic93 _ _ _ Shared03.fact26 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact186 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic93 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact187 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic93 _ _ _ Shared03.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact188 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic93 _ _ _ Shared03.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact189 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact213 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty (ℕ → Bool) := by
  have h407 : Nonempty (ℕ → Bool) := inferInstance
  exact h407
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h408 : Nonempty (ℕ → Bool) := condition190
  have _h409 : Nonempty ℚ := condition10
  propLogic140 _ _ _ _ _ Shared03.fact32 Shared02.fact223 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact192 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact193 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact194 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h417 : Nonempty (ℕ → Bool) := condition190
  have _h418 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact195 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic89 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact196 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic91 _ _ _ fact194 fact195 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℚ))) (h2 := h2))
private theorem fact197 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic14 _ _ _ Shared03.fact27 Shared02.fact218 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact198 : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact36 Shared02.fact226 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact199 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic97 _ _ _ Shared03.fact29 Shared02.fact222 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact200 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact0 Shared02.fact225 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact201 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic160 _ _ _ _ _ _ _ Shared03.fact41 fact118 Shared02.fact214 Shared02.fact215 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact202 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact203 : T1Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact47 Shared02.fact229 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact204 : T2Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact13 Shared02.fact228 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact205 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared02.fact212 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact206 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact35 Shared02.fact224 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact207 : ¬(Finite ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic89 _ _ _ Shared03.fact24 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact208 : T0Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared03.fact4 Shared02.fact230 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact209 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ fact0 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (ℚ)))
private theorem fact210 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ fact3 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact211 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ fact2 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact212 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ fact6 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact213 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact231 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact214 : ¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact213 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty Unit := by
  have h460 : Nonempty Unit := inferInstance
  exact h460
private theorem fact216 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  have _h461 : Nonempty Unit := condition215
  have _h462 : Nonempty ℚ := condition10
  propLogic209 _ _ _ Shared01.fact206 fact98 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact217 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact218 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact219 : ¬(PreconnectedSpace ((Unit) ⊕ (ℚ))) :=
  have _h470 : Nonempty Unit := condition215
  have _h471 : Nonempty ℚ := condition10
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (ℚ)))
private theorem fact220 : ¬(DiscreteTopology ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared02.fact215 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact221 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic91 _ _ _ fact219 fact220 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (ℚ))) (h2 := h2))
private theorem fact222 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic14 _ _ _ Shared01.fact204 Shared02.fact218 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact223 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact208 Shared02.fact226 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact224 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ)) :=
  have _h481 : Nonempty Unit := condition215
  have _h482 : Nonempty ℚ := condition10
  propLogic106 _ _ _ _ Shared01.fact198 Shared01.fact205 Shared02.fact219 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (ℚ)))
private theorem fact225 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact212 Shared02.fact225 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact226 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic160 _ _ _ _ _ _ _ Shared01.fact210 fact118 Shared02.fact214 Shared02.fact215 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ))) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact228 : T1Space ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact215 Shared02.fact229 («conditional_rule.sum-t1» (X := (Unit)) (Y := (ℚ)))
private theorem fact229 : T2Space ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact214 Shared02.fact228 («conditional_rule.sum-t2» (X := (Unit)) (Y := (ℚ)))
private theorem fact230 : ¬(CompactSpace ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared02.fact212 («conditional_rule.sum-compact» (X := (Unit)) (Y := (ℚ)))
private theorem fact231 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact207 Shared02.fact224 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (ℚ)))
private theorem fact232 : ¬(Finite ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ fact30 («conditional_rule.sum-finite» (X := (Unit)) (Y := (ℚ)))
private theorem fact233 : T0Space ((Unit) ⊕ (ℚ)) :=
  propLogic85 _ _ _ Shared01.fact213 Shared02.fact230 («conditional_rule.sum-t0» (X := (Unit)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty TopologyByExample.RealDirectSum := by
  have h504 : Nonempty TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.nonempty
  exact h504
private theorem fact235 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h503 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h505 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact147 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact236 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  have _h508 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h509 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact138 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact237 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  have _h512 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h513 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact137 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact238 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  have _h516 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h517 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact129 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact239 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have _h520 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h521 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact153 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact240 : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.cwComplexSpace
private theorem fact241 : T2Space TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealDirectSum)))
private theorem fact242 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
private theorem fact243 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  have _h526 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  propLogic168 _ _ _ _ Shared00.fact151 fact241 fact242 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact244 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
private theorem fact245 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact246 : TopologyByExample.HomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact247 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic14 _ _ _ Shared00.fact139 fact246 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact248 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic14 _ _ _ Shared00.fact132 fact245 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact249 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ Shared00.fact127 Shared00.fact141 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact250 : ¬(PreconnectedSpace (sp1)) :=
  have _h540 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h541 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic89 _ _ _ fact249 («conditional_rule.product-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact251 : LocallyConnectedSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact252 : ¬(DiscreteTopology TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RealDirectSum)))
private theorem fact253 : ¬(TotallyDisconnectedSpace TopologyByExample.RealDirectSum) :=
  propLogic46 _ _ _ fact251 fact252 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealDirectSum)))
private theorem fact254 : ¬(TotallySeparatedSpace TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact255 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h552 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h553 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic83 _ _ _ fact254 («conditional_rule.product-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact256 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact250 fact255 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact257 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic22 _ _ _ Shared00.fact127 Shared00.fact128 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact258 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  have _h559 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h560 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic210 _ _ _ _ _ Shared00.fact139 fact257 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact259 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact260 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic14 _ _ _ Shared00.fact140 fact259 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact261 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
private theorem fact262 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact263 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic14 _ _ _ Shared00.fact146 fact262 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact264 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h571 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h572 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic93 _ _ _ Shared00.fact142 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact265 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic131 _ _ _ _ _ Shared00.fact127 fact261 («conditional_rule.product-slh-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact266 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h578 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic41 _ _ Shared00.fact149 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact267 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic53 _ _ fact266 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact268 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic14 _ _ _ Shared00.fact131 fact244 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact269 : T1Space TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealDirectSum)))
private theorem fact270 : T1Space (sp1) :=
  propLogic14 _ _ _ Shared00.fact152 fact269 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact271 : T2Space (sp1) :=
  propLogic14 _ _ _ Shared00.fact151 fact241 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact272 : ¬(CompactSpace (sp1)) :=
  have _h590 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h591 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic89 _ _ _ Shared00.fact133 («conditional_rule.product-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact273 : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_firstCountable
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealDirectSum)))
private theorem fact275 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h596 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h597 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic83 _ _ _ fact274 («conditional_rule.product-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact276 : ¬(DiscreteTopology (sp1)) :=
  have _h600 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  propLogic41 _ _ fact252 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact277 : ¬(Finite (sp1)) :=
  have _h603 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition162
  have _h604 : Nonempty TopologyByExample.RealDirectSum := condition234
  propLogic89 _ _ _ Shared00.fact128 («conditional_rule.product-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact278 : T0Space TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealDirectSum)))
private theorem fact279 : T0Space (sp1) :=
  propLogic14 _ _ _ Shared00.fact150 fact278 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h611 : ((TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h610 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic43 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact256 h611
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h613 : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h612 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact253 h613
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
  have h615 : ((TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h614 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := propLogic43 (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact240 h615
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := by
  have h617 : ((TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h616 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := propLogic26 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact232 h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h619 : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h618 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic43 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact258 h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := by
  have h621 : ((TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h620 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := propLogic43 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact249 h621
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : TopologyByExample.HasIsolatedPoint (sp2) := by
  have h624 : (((TopologyByExample.HasIsolatedPoint (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp2))))
  have h623 : TopologyByExample.HasIsolatedPoint (sp2) := propLogic42 (TopologyByExample.HasIsolatedPoint (sp2)) h624
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h628 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h627 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic46 (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact236 Shared02.fact242 h628
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h629 : ((TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h626 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic43 (TopologyByExample.ScatteredSpace (sp2)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact287 h629
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(DiscreteTopology (sp2)) := by
  have h630 : (DiscreteTopology (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h625 : ¬(DiscreteTopology (sp2)) := propLogic2 (DiscreteTopology (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact288 h630
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := by
  have h631 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.HasIsolatedPoint (sp2) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h622 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := propLogic23 (DiscreteTopology (sp2)) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact286 fact289 h631
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h633 : (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp2))
  have h632 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact283 fact284 h633
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h635 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h634 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact291 h635
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := by
  have h638 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h637 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h644 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h643 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact245 h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h646 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h645 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact255 h646
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h647 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h642 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic211 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 fact294 fact295 fact287 h647
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h648 : (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X)) → (Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.RealLayeredSpace.X)
  have h641 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic212 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact243 fact296 Shared02.fact252 h648
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := by
  have h649 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h640 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := propLogic149 (TopologyByExample.BiconnectedSpace (sp2)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact251 fact297 h649
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(Subsingleton (sp2)) := by
  have h650 : (Subsingleton (sp2)) → (TopologyByExample.BiconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp2))
  have h639 : ¬(Subsingleton (sp2)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp2)) (Subsingleton (sp2)) fact298 h650
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
  have h651 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h636 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact293 fact299 h651
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h653 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h652 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact254 h653
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.PathPreconnectedSpace (sp2) := by
  have h657 : (((TopologyByExample.PathPreconnectedSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp2))))
  have h656 : TopologyByExample.PathPreconnectedSpace (sp2) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp2)) h657
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : PreconnectedSpace (sp2) := by
  have h658 : (TopologyByExample.PathPreconnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h655 : PreconnectedSpace (sp2) := propLogic1 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) fact302 h658
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := by
  have h659 : (TopologyByExample.OpenOrbitsSpace (sp2)) → (PreconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace (sp2) := h1
    let : PreconnectedSpace (sp2) := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h654 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := propLogic72 (PreconnectedSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact303 fact290 h659
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : T0Space (sp2) := by
  have h662 : ((T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h661 : T0Space (sp2) := propLogic26 (T0Space (sp2)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 h662
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h663 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h660 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) fact283 fact305 fact289 h663
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologicalSpace.SeparableSpace (sp2) := by
  have h666 : (((TopologicalSpace.SeparableSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (sp2))))
  have h665 : TopologicalSpace.SeparableSpace (sp2) := propLogic42 (TopologicalSpace.SeparableSpace (sp2)) h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(Countable (sp2)) := by
  have h668 : ((Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h667 : ¬(Countable (sp2)) := propLogic43 (Countable (sp2)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact241 h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h669 : (TopologicalSpace.SeparableSpace (sp2)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (Countable (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp2) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp2))
  have h664 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic78 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact307 fact283 fact308 h669
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h674 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h673 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic72 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact250 Shared02.fact246 h674
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := by
  have h675 : (((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h672 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := propLogic41 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact310 h675
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(T2Space (sp2)) := by
  have h676 : (T2Space (sp2)) → (TopologyByExample.PathPreconnectedSpace (sp2)) → (TopologyByExample.ArcConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T2Space (sp2) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp2))
  have h671 : ¬(T2Space (sp2)) := propLogic23 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) (T2Space (sp2)) fact302 fact311 h676
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h677 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h670 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact305 fact312 h677
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h681 : (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h680 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic28 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact237 Shared02.fact243 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.DSpace (sp2)) := by
  have h682 : ((TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h679 : ¬(TopologyByExample.DSpace (sp2)) := propLogic43 (TopologyByExample.DSpace (sp2)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact314 h682
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(T1Space (sp2)) := by
  have h683 : (T1Space (sp2)) → (TopologyByExample.DSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp2))
  have h678 : ¬(T1Space (sp2)) := propLogic4 (TopologyByExample.DSpace (sp2)) (T1Space (sp2)) fact315 h683
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(CompactSpace (sp2)) := by
  have h685 : ((CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h684 : ¬(CompactSpace (sp2)) := propLogic43 (CompactSpace (sp2)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact244 h685
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(SecondCountableTopology (sp2)) := by
  have h688 : ((SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-second-countable» (X := X) : (SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h687 : ¬(SecondCountableTopology (sp2)) := propLogic43 (SecondCountableTopology (sp2)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact257 h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h689 : (TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.SeparableSpace (sp2)) → (SecondCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    let : TopologicalSpace.SeparableSpace (sp2) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp2))
  have h686 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic3 (TopologicalSpace.MetrizableSpace (sp2)) (SecondCountableTopology (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact307 fact318 h689
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(Finite (sp2)) := by
  have h691 : ((Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h690 : ¬(Finite (sp2)) := propLogic43 (Finite (sp2)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact252 h691
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h693 : ((TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h692 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic43 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact256 h693
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h695 : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h694 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact253 h695
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h697 : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h696 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic43 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact240 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h699 : ((TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h698 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic26 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact232 h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h701 : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h700 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic43 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact258 h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h703 : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h702 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic43 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact249 h703
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.HasFocalPoint (sp3) := by
  have h706 : (((TopologyByExample.HasFocalPoint (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-has-focal-point» (X := X) : ((TopologyByExample.HasFocalPoint (sp3))))
  have h705 : TopologyByExample.HasFocalPoint (sp3) := propLogic42 (TopologyByExample.HasFocalPoint (sp3)) h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(SecondCountableTopology (sp3)) := by
  have h709 : ((SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-second-countable» (X := X) : (SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h708 : ¬(SecondCountableTopology (sp3)) := propLogic43 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact257 h709
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(IndiscreteTopology (sp3)) := by
  have h710 : (IndiscreteTopology (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : IndiscreteTopology (sp3) := h1
    exact («conditional_rule.indiscrete-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h707 : ¬(IndiscreteTopology (sp3)) := propLogic2 (IndiscreteTopology (sp3)) (SecondCountableTopology (sp3)) fact328 h710
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h711 : (TopologyByExample.HasFocalPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp3)) → (IndiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.HasFocalPoint (sp3) := h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h2
    exact («conditional_rule.has-focal-point-homogeneous-implies-indiscrete» (X := X) : IndiscreteTopology (sp3))
  have h704 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic18 (TopologyByExample.HasFocalPoint (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) (IndiscreteTopology (sp3)) fact327 fact329 h711
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h713 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h712 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact324 fact325 h713
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h715 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h714 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact331 h715
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := by
  have h718 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h717 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := by
  have h721 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h720 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := propLogic149 (TopologyByExample.BiconnectedSpace (sp3)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact251 fact297 h721
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(Subsingleton (sp3)) := by
  have h722 : (Subsingleton (sp3)) → (TopologyByExample.BiconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp3))
  have h719 : ¬(Subsingleton (sp3)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp3)) (Subsingleton (sp3)) fact334 h722
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h723 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h716 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact333 fact335 h723
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h725 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h724 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact254 h725
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : CompactSpace (sp3) := by
  have h728 : (((CompactSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp3))))
  have h727 : CompactSpace (sp3) := propLogic42 (CompactSpace (sp3)) h728
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : T0Space (sp3) := by
  have h730 : ((T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h729 : T0Space (sp3) := propLogic26 (T0Space (sp3)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.DSpace (sp3)) := by
  have h733 : ((TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h732 : ¬(TopologyByExample.DSpace (sp3)) := propLogic43 (TopologyByExample.DSpace (sp3)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact314 h733
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(T1Space (sp3)) := by
  have h734 : (T1Space (sp3)) → (TopologyByExample.DSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp3))
  have h731 : ¬(T1Space (sp3)) := propLogic4 (TopologyByExample.DSpace (sp3)) (T1Space (sp3)) fact340 h734
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := by
  have h735 : (CompactSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) → (T1Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : T0Space (sp3) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp3) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp3))
  have h726 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := propLogic31 (CompactSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) (T0Space (sp3)) (T1Space (sp3)) fact338 fact339 fact341 h735
  exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h739 : ((TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h738 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic43 (TopologyByExample.ScatteredSpace (sp3)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact287 h739
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(DiscreteTopology (sp3)) := by
  have h740 : (DiscreteTopology (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3))
  have h737 : ¬(DiscreteTopology (sp3)) := propLogic2 (DiscreteTopology (sp3)) (TopologyByExample.ScatteredSpace (sp3)) fact343 h740
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h741 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h736 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact324 fact339 fact344 h741
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologicalSpace.SeparableSpace (sp3) := by
  have h744 : ((TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-separable» (X := X) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h743 : TopologicalSpace.SeparableSpace (sp3) := propLogic26 (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact238 h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(Countable (sp3)) := by
  have h746 : ((Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h745 : ¬(Countable (sp3)) := propLogic43 (Countable (sp3)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact241 h746
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h747 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Countable (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp3))
  have h742 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic78 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact346 fact324 fact347 h747
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h753 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.well-filtered-t0-implies-d-space» (X := X) : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h752 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic46 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 fact314 h753
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h754 : (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.sober-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h751 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact349 h754
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp3)) := by
  have h755 : ((TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h750 : ¬(TopologyByExample.SoberSpace (sp3)) := propLogic43 (TopologyByExample.SoberSpace (sp3)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact350 h755
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(T2Space (sp3)) := by
  have h756 : (T2Space (sp3)) → (TopologyByExample.SoberSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T2Space (sp3) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp3))
  have h749 : ¬(T2Space (sp3)) := propLogic4 (TopologyByExample.SoberSpace (sp3)) (T2Space (sp3)) fact351 h756
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h757 : (T0Space (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : T0Space (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp3))
  have h748 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (T0Space (sp3)) (T2Space (sp3)) fact339 fact352 h757
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : PreconnectedSpace (sp3) := by
  have h759 : (((PreconnectedSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp3))))
  have h758 : PreconnectedSpace (sp3) := propLogic42 (PreconnectedSpace (sp3)) h759
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h761 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h760 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic3 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact346 fact328 h761
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(Finite (sp3)) := by
  have h763 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h762 : ¬(Finite (sp3)) := propLogic43 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact252 h763
  exact h762
private theorem fact357 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic99 _ _ _ Shared03.fact292 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact358 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic99 _ _ _ Shared03.fact289 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic99 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact360 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic99 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic99 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact362 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ Shared02.fact185 Shared02.fact206 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ Shared02.fact194 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact364 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic10 _ _ _ Shared02.fact196 fact363 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition365 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h782 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h782
private theorem fact366 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h781 : Nonempty ℕ := condition100
  have _h783 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition365
  propLogic130 _ _ _ _ _ Shared03.fact273 Shared03.fact282 fact362 fact364 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition367 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h787 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h787
private theorem fact368 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h786 : Nonempty ℕ := condition100
  have _h788 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition367
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact281 Shared02.fact189 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact369 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact370 : ¬(PreconnectedSpace (sp4)) :=
  have _h794 : Nonempty ℕ := condition100
  have _h795 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition365
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact371 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic110 _ _ _ Shared02.fact208 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact370 fact371 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact373 : ¬(DiscreteTopology (sp4)) :=
  propLogic110 _ _ _ fact363 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact374 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ fact370 fact373 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact375 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact138 Shared02.fact197 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic102 _ _ _ Shared02.fact143 Shared02.fact201 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h809 : Nonempty ℕ := condition100
  have _h810 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition365
  propLogic106 _ _ _ _ Shared03.fact273 Shared02.fact200 fact364 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact378 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic110 _ _ _ Shared02.fact202 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact379 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h815 : Nonempty ℕ := condition100
  have _h816 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition367
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact147 Shared02.fact191 Shared03.fact281 Shared02.fact189 Shared02.fact195 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact380 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact381 : T1Space (sp4) :=
  propLogic102 _ _ _ Shared02.fact150 Shared02.fact204 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact382 : T2Space (sp4) :=
  propLogic102 _ _ _ Shared02.fact149 Shared02.fact206 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : ¬(CompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact384 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic102 _ _ _ Shared02.fact141 Shared02.fact186 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : ¬(Finite (sp4)) :=
  propLogic101 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : T0Space (sp4) :=
  propLogic102 _ _ _ Shared03.fact279 Shared02.fact205 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact1, fact4, fact5, fact7, fact8, fact9, fact11, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact13, fact22, fact24, fact26, fact27, fact29, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact13) (dec_false fact22) (dec_false fact24) (dec_true fact26) (dec_false fact27) (dec_false fact29) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact12, realises0⟩
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact50, fact40, fact51, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact40) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact39, realises1⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨fact0, fact3, fact2, fact6, Shared02.fact231, Shared02.fact213, Shared02.fact217, Shared02.fact210, fact57, fact58, Shared02.fact218, Shared02.fact226, Shared02.fact222, Shared02.fact225, Shared02.fact216, Shared02.fact209, Shared02.fact229, Shared02.fact228, Shared02.fact212, fact62, Shared02.fact224, Shared02.fact215, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false fact0) (dec_false fact3) (dec_false fact2) (dec_false fact6) (dec_false Shared02.fact231) (dec_false Shared02.fact213) (dec_true Shared02.fact217) (dec_true Shared02.fact210) (dec_true fact57) (dec_false fact58) (dec_true Shared02.fact218) (dec_true Shared02.fact226) (dec_false Shared02.fact222) (dec_true Shared02.fact225) (dec_false Shared02.fact216) (dec_true Shared02.fact209) (dec_true Shared02.fact229) (dec_true Shared02.fact228) (dec_false Shared02.fact212) (dec_false fact62) (dec_true Shared02.fact224) (dec_false Shared02.fact215) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact230, realises3⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact63, fact64, fact65, fact66, fact67, fact71, fact74, fact73, fact78, fact80, fact81, fact82, fact83, fact84, fact85, fact72, fact86, fact70, fact87, fact76, fact88, fact79, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact71) (dec_true fact74) (dec_true fact73) (dec_false fact78) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_true fact72) (dec_true fact86) (dec_true fact70) (dec_false fact87) (dec_false fact76) (dec_true fact88) (dec_false fact79) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact90, realises22⟩
-- 00000000001010000000000: sum(discrete-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact102, fact105, fact109, fact111, fact112, fact113, fact115, fact116, fact121, fact123, fact104, fact124, fact125, fact106, fact126, fact110, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (5120 : Nat).testBit i.val) :=
  Core.mk_realises 5120 (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact102) (dec_false fact105) (dec_false fact109) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_true fact115) (dec_false fact116) (dec_false fact121) (dec_false fact123) (dec_false fact104) (dec_false fact124) (dec_false fact125) (dec_false fact106) (dec_false fact126) (dec_false fact110) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5120 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact103, realises99⟩
-- 00000000001010000010000: sum(finite-discrete, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact136, fact139, fact142, fact144, fact145, fact146, fact147, fact148, fact149, fact151, fact138, fact152, fact153, fact140, fact154, fact143, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (267264 : Nat).testBit i.val) :=
  Core.mk_realises 267264 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact139) (dec_false fact142) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_false fact138) (dec_false fact152) (dec_true fact153) (dec_false fact140) (dec_false fact154) (dec_false fact143) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267264 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact137, realises100⟩
-- 00000000001010100000000: sum(discrete-ordinal-limit-successors, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact156, fact157, fact158, fact159, fact160, fact161, fact163, fact166, fact169, fact171, fact172, fact173, fact174, fact175, fact177, fact179, fact165, fact180, fact181, fact167, fact182, fact170, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (21504 : Nat).testBit i.val) :=
  Core.mk_realises 21504 (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact166) (dec_false fact169) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_true fact177) (dec_false fact179) (dec_false fact165) (dec_false fact180) (dec_false fact181) (dec_false fact167) (dec_false fact182) (dec_false fact170) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact164, realises103⟩
-- 00000000001101001100100: sum(cantor-set, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ)))) ∧ (T1Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (T2Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (ℚ)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact191, fact192, fact193, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact194, fact206, fact195, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((ℕ → Bool) ⊕ (ℚ)) = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  Core.mk_realises 1256448 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_false fact194) (dec_true fact206) (dec_false fact195) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℚ)), inferInstance, fact208, realises110⟩
-- 00000000001111001100100: sum(one-point-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ)))) ∧ (T1Space ((Unit) ⊕ (ℚ))) ∧ (T2Space ((Unit) ⊕ (ℚ))) ∧ (¬(CompactSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (ℚ)))) ∧ (¬(Finite ((Unit) ⊕ (ℚ)))) := ⟨fact209, fact210, fact211, fact212, fact213, fact214, fact216, fact217, fact218, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact219, fact231, fact220, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((Unit) ⊕ (ℚ)) = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  Core.mk_realises 1260544 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact221) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact219) (dec_true fact231) (dec_false fact220) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (ℚ)), inferInstance, fact233, realises116⟩
-- 00000011001101111100000: product(discrete-ordinal-limit-successors, real-direct-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) := ⟨fact235, fact236, fact237, fact238, fact239, fact243, fact247, fact248, fact256, fact258, fact260, fact263, fact264, fact265, fact267, fact268, fact270, fact271, fact272, fact250, fact275, fact276, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)) = (fun i ↦ (257216 : Nat).testBit i.val) :=
  Core.mk_realises 257216 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact243) (dec_true fact247) (dec_true fact248) (dec_false fact256) (dec_false fact258) (dec_true fact260) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_true fact267) (dec_true fact268) (dec_true fact270) (dec_true fact271) (dec_false fact272) (dec_false fact250) (dec_false fact275) (dec_false fact276) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)), inferInstance, fact279, realises120⟩
-- 00010000001010000001000: closed-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact290, fact291, fact292, fact300, fact301, fact304, fact293, fact306, fact309, fact313, fact316, fact312, fact317, fact303, fact319, fact289, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (529416 : Nat).testBit i.val) :=
  Core.mk_realises 529416 (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact300) (dec_true fact301) (dec_false fact304) (dec_true fact293) (dec_false fact306) (dec_false fact309) (dec_false fact313) (dec_false fact316) (dec_false fact312) (dec_false fact317) (dec_true fact303) (dec_false fact319) (dec_false fact289) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact305, realises162⟩
-- 00010000001010000011000: open-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact321, fact322, fact323, fact324, fact325, fact326, fact330, fact331, fact332, fact336, fact337, fact342, fact333, fact345, fact348, fact353, fact341, fact352, fact338, fact354, fact355, fact344, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (791560 : Nat).testBit i.val) :=
  Core.mk_realises 791560 (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact336) (dec_true fact337) (dec_false fact342) (dec_true fact333) (dec_false fact345) (dec_false fact348) (dec_false fact353) (dec_false fact341) (dec_false fact352) (dec_true fact338) (dec_true fact354) (dec_false fact355) (dec_false fact344) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact339, realises163⟩
-- 00000100001110001100100: sum(discrete-naturals, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (T2Space ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨fact357, fact358, fact359, fact360, fact361, fact366, fact368, fact369, fact372, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact370, fact384, fact373, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1252384 : Nat).testBit i.val) :=
  Core.mk_realises 1252384 (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact366) (dec_false fact368) (dec_false fact369) (dec_false fact372) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_false fact370) (dec_true fact384) (dec_false fact373) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252384 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, fact386, realises191⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
