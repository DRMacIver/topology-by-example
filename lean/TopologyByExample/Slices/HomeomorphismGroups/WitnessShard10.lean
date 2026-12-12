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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealDirectSum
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
private noncomputable abbrev sp4 := (Bool) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp5 := (ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (ℝ)
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic31 _ _ Shared02.fact170 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic31 _ _ Shared02.fact158 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic31 _ _ Shared02.fact156 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic31 _ _ Shared02.fact148 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic31 _ _ Shared02.fact147 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic31 _ _ Shared02.fact151 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp8) :=
  propLogic33 _ _ Shared02.fact175 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp8)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic33 _ _ Shared02.fact160 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic183 _ _ Shared02.fact172 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(CompletelyRegularSpace (sp8)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact18 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact20 : ¬(T2Space (sp8)) :=
  have _h46 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact21 : CompactSpace (sp8) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact22 : PreconnectedSpace (sp8) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h53 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact24 : ¬(DiscreteTopology (sp8)) :=
  have _h56 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact25 : ¬(Finite (sp8)) :=
  propLogic31 _ _ Shared02.fact157 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic31 _ _ Shared00.fact248 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact27 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ Shared00.fact238 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ Shared00.fact233 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ Shared00.fact221 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ Shared00.fact220 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact31 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic33 _ _ Shared00.fact224 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty ℝ := by
  have h73 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h73
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h74 : Nonempty ℝ := condition32
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact34 : T0Space (sp6) :=
  propLogic33 _ _ Shared00.fact253 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact35 : ¬(T1Space (sp6)) :=
  have _h80 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact38 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact33 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic33 _ _ Shared00.fact239 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact40 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h90 : Nonempty ℝ := condition32
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact41 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact42 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h97 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact44 : ¬(T2Space (sp6)) :=
  have _h101 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ _ fact34 fact44 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp6)))
private theorem fact46 : ¬(CompactSpace (sp6)) :=
  propLogic31 _ _ Shared00.fact223 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact47 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact48 : PreconnectedSpace (sp6) :=
  propLogic14 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic13 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp6)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h114 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact51 : ¬(DiscreteTopology (sp6)) :=
  propLogic13 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp6)))
private theorem fact52 : ¬(Finite (sp6)) :=
  propLogic31 _ _ Shared00.fact237 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact248 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared00.fact238 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact55 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared00.fact233 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared00.fact221 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic31 _ _ Shared00.fact220 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact58 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic33 _ _ Shared00.fact224 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h132 : Nonempty ℝ := condition32
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact60 : T0Space (sp7) :=
  propLogic33 _ _ Shared00.fact253 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact61 : ¬(T1Space (sp7)) :=
  have _h138 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact62 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact64 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact65 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic33 _ _ Shared00.fact239 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  have _h148 : Nonempty ℝ := condition32
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact67 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h155 : Nonempty ℝ := condition32
  propLogic183 _ _ Shared00.fact250 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact70 : ¬(CompletelyRegularSpace (sp7)) :=
  have _h159 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact70 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact72 : ¬(T2Space (sp7)) :=
  have _h163 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact73 : CompactSpace (sp7) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact74 : PreconnectedSpace (sp7) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h170 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact76 : ¬(DiscreteTopology (sp7)) :=
  have _h173 : Nonempty ℝ := condition32
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact77 : ¬(Finite (sp7)) :=
  propLogic31 _ _ Shared00.fact237 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact78 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h178 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h177 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic148 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact209 fact78 Shared01.fact224 h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h180 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h179 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 Shared01.fact215 h180
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h182 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact78 Shared01.fact206 Shared01.fact214 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h184 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h183 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact78 Shared01.fact206 Shared01.fact214 h184
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h186 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic64 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact210 fact78 Shared01.fact213 h186
  exact h185
private theorem fact84 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h189 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h188 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic60 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact84 Shared01.fact220 h189
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h190 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 fact85 h190
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h193 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h192 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic14 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact223 h193
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h194 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h191 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic14 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact87 h194
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h196 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h195 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic13 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact85 h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h198 : ((TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h197 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic31 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact225 h198
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h200 : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h199 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact218 h200
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
  have h202 : ((TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h201 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact212 h202
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := by
  have h204 : ((TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h203 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := propLogic33 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact78 h204
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h206 : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h205 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact227 h206
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := by
  have h208 : ((TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h207 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := propLogic31 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact79 h208
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : TopologyByExample.HasIsolatedPoint (sp2) := by
  have h211 : (((TopologyByExample.HasIsolatedPoint (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp2))))
  have h210 : TopologyByExample.HasIsolatedPoint (sp2) := propLogic26 (TopologyByExample.HasIsolatedPoint (sp2)) h211
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h215 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h214 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic42 (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact208 Shared01.fact214 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h216 : ((TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h213 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic31 (TopologyByExample.ScatteredSpace (sp2)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact97 h216
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(DiscreteTopology (sp2)) := by
  have h217 : (DiscreteTopology (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h212 : ¬(DiscreteTopology (sp2)) := propLogic13 (DiscreteTopology (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact98 h217
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := by
  have h218 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.HasIsolatedPoint (sp2) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h209 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := propLogic12 (DiscreteTopology (sp2)) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact96 fact99 h218
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h220 : (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp2))
  have h219 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact93 fact94 h220
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h222 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h221 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact101 h222
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := by
  have h225 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h224 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) h225
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h231 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h230 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic14 (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact223 h231
  exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h233 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h232 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact84 h233
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h234 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h229 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic202 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 fact104 fact105 fact97 h234
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h235 : (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X)) → (Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.RealLayeredSpace.X)
  have h228 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic203 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact215 fact106 Shared01.fact217 h235
  exact h228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := by
  have h236 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h227 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := propLogic144 (TopologyByExample.BiconnectedSpace (sp2)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact88 fact107 h236
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(Subsingleton (sp2)) := by
  have h237 : (Subsingleton (sp2)) → (TopologyByExample.BiconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp2))
  have h226 : ¬(Subsingleton (sp2)) := propLogic7 (TopologyByExample.BiconnectedSpace (sp2)) (Subsingleton (sp2)) fact108 h237
  exact h226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
  have h238 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h223 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact103 fact109 h238
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h240 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h239 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact219 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.PathPreconnectedSpace (sp2) := by
  have h244 : (((TopologyByExample.PathPreconnectedSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp2))))
  have h243 : TopologyByExample.PathPreconnectedSpace (sp2) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp2)) h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : PreconnectedSpace (sp2) := by
  have h245 : (TopologyByExample.PathPreconnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h242 : PreconnectedSpace (sp2) := propLogic14 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) fact112 h245
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := by
  have h246 : (TopologyByExample.OpenOrbitsSpace (sp2)) → (PreconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace (sp2) := h1
    let : PreconnectedSpace (sp2) := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h241 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := propLogic46 (PreconnectedSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact113 fact100 h246
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : T0Space (sp2) := by
  have h249 : ((T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h248 : T0Space (sp2) := propLogic33 (T0Space (sp2)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 h249
  exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h250 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) fact93 fact115 fact99 h250
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : TopologicalSpace.SeparableSpace (sp2) := by
  have h253 : (((TopologicalSpace.SeparableSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (sp2))))
  have h252 : TopologicalSpace.SeparableSpace (sp2) := propLogic26 (TopologicalSpace.SeparableSpace (sp2)) h253
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(Countable (sp2)) := by
  have h255 : ((Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h254 : ¬(Countable (sp2)) := propLogic31 (Countable (sp2)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact213 h255
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h256 : (TopologicalSpace.SeparableSpace (sp2)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (Countable (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp2) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp2))
  have h251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic64 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact117 fact93 fact118 h256
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h261 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic46 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact87 Shared01.fact220 h261
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := by
  have h262 : (((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h259 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := propLogic25 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact120 h262
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(T2Space (sp2)) := by
  have h263 : (T2Space (sp2)) → (TopologyByExample.PathPreconnectedSpace (sp2)) → (TopologyByExample.ArcConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T2Space (sp2) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp2))
  have h258 : ¬(T2Space (sp2)) := propLogic12 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) (T2Space (sp2)) fact112 fact121 h263
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h264 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact115 fact122 h264
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h268 : (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h267 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic45 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact209 Shared01.fact215 h268
  exact h267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.DSpace (sp2)) := by
  have h269 : ((TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h266 : ¬(TopologyByExample.DSpace (sp2)) := propLogic31 (TopologyByExample.DSpace (sp2)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact124 h269
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(T1Space (sp2)) := by
  have h270 : (T1Space (sp2)) → (TopologyByExample.DSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp2))
  have h265 : ¬(T1Space (sp2)) := propLogic7 (TopologyByExample.DSpace (sp2)) (T1Space (sp2)) fact125 h270
  exact h265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(CompactSpace (sp2)) := by
  have h272 : ((CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h271 : ¬(CompactSpace (sp2)) := propLogic31 (CompactSpace (sp2)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact216 h272
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(SecondCountableTopology (sp2)) := by
  have h275 : ((SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-second-countable» (X := X) : (SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h274 : ¬(SecondCountableTopology (sp2)) := propLogic31 (SecondCountableTopology (sp2)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact226 h275
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h276 : (TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.SeparableSpace (sp2)) → (SecondCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    let : TopologicalSpace.SeparableSpace (sp2) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp2))
  have h273 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic53 (TopologicalSpace.MetrizableSpace (sp2)) (SecondCountableTopology (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact117 fact128 h276
  exact h273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(Finite (sp2)) := by
  have h278 : ((Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h277 : ¬(Finite (sp2)) := propLogic31 (Finite (sp2)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact217 h278
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h280 : ((TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h279 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic31 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact225 h280
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h282 : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h281 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact218 h282
  exact h281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h284 : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h283 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic31 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact212 h284
  exact h283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h286 : ((TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h285 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic33 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact78 h286
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h288 : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h287 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact227 h288
  exact h287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h290 : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h289 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic31 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact79 h290
  exact h289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : CompactSpace (sp3) := by
  have h294 : (((CompactSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp3))))
  have h293 : CompactSpace (sp3) := propLogic26 (CompactSpace (sp3)) h294
  exact h293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : T0Space (sp3) := by
  have h296 : ((T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h295 : T0Space (sp3) := propLogic33 (T0Space (sp3)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 h296
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.DSpace (sp3)) := by
  have h299 : ((TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h298 : ¬(TopologyByExample.DSpace (sp3)) := propLogic31 (TopologyByExample.DSpace (sp3)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact124 h299
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(T1Space (sp3)) := by
  have h300 : (T1Space (sp3)) → (TopologyByExample.DSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp3))
  have h297 : ¬(T1Space (sp3)) := propLogic7 (TopologyByExample.DSpace (sp3)) (T1Space (sp3)) fact139 h300
  exact h297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := by
  have h301 : (CompactSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) → (T1Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : T0Space (sp3) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp3) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp3))
  have h292 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := propLogic66 (CompactSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) (T0Space (sp3)) (T1Space (sp3)) fact137 fact138 fact140 h301
  exact h292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h302 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h291 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) fact141 h302
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h304 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h303 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact134 fact135 h304
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h306 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h305 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact143 h306
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := by
  have h309 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h308 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) h309
  exact h308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := by
  have h312 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h311 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := propLogic144 (TopologyByExample.BiconnectedSpace (sp3)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact88 fact107 h312
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(Subsingleton (sp3)) := by
  have h313 : (Subsingleton (sp3)) → (TopologyByExample.BiconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp3))
  have h310 : ¬(Subsingleton (sp3)) := propLogic7 (TopologyByExample.BiconnectedSpace (sp3)) (Subsingleton (sp3)) fact146 h313
  exact h310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h314 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact145 fact147 h314
  exact h307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h316 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h315 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact219 h316
  exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h320 : ((TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h319 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic31 (TopologyByExample.ScatteredSpace (sp3)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact97 h320
  exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(DiscreteTopology (sp3)) := by
  have h321 : (DiscreteTopology (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3))
  have h318 : ¬(DiscreteTopology (sp3)) := propLogic13 (DiscreteTopology (sp3)) (TopologyByExample.ScatteredSpace (sp3)) fact150 h321
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h322 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h317 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact134 fact138 fact151 h322
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologicalSpace.SeparableSpace (sp3) := by
  have h325 : ((TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-separable» (X := X) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h324 : TopologicalSpace.SeparableSpace (sp3) := propLogic33 (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact210 h325
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(Countable (sp3)) := by
  have h327 : ((Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h326 : ¬(Countable (sp3)) := propLogic31 (Countable (sp3)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact213 h327
  exact h326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h328 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Countable (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp3))
  have h323 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic64 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact153 fact134 fact154 h328
  exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h334 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.well-filtered-t0-implies-d-space» (X := X) : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h333 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic42 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact206 fact124 h334
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h335 : (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.sober-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h332 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic13 (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact156 h335
  exact h332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp3)) := by
  have h336 : ((TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h331 : ¬(TopologyByExample.SoberSpace (sp3)) := propLogic31 (TopologyByExample.SoberSpace (sp3)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact157 h336
  exact h331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(T2Space (sp3)) := by
  have h337 : (T2Space (sp3)) → (TopologyByExample.SoberSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T2Space (sp3) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp3))
  have h330 : ¬(T2Space (sp3)) := propLogic7 (TopologyByExample.SoberSpace (sp3)) (T2Space (sp3)) fact158 h337
  exact h330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h338 : (T0Space (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : T0Space (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp3))
  have h329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (T0Space (sp3)) (T2Space (sp3)) fact138 fact159 h338
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : PreconnectedSpace (sp3) := by
  have h340 : (((PreconnectedSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp3))))
  have h339 : PreconnectedSpace (sp3) := propLogic26 (PreconnectedSpace (sp3)) h340
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(SecondCountableTopology (sp3)) := by
  have h343 : ((SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-second-countable» (X := X) : (SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h342 : ¬(SecondCountableTopology (sp3)) := propLogic31 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact226 h343
  exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h344 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h341 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic53 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact153 fact162 h344
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(Finite (sp3)) := by
  have h346 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h345 : ¬(Finite (sp3)) := propLogic31 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact217 h346
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h349 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h349
  have h350 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h349
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h350
  have h348 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h349
    let h_infinite := h350
    exact (inferInstance))
  exact h348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty TopologyByExample.RealDirectSum := by
  have h352 : Nonempty TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.nonempty
  exact h352
private theorem fact167 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h351 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h353 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact179 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact168 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  have _h356 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h357 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact170 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact169 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  have _h360 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h361 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact169 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact170 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  have _h364 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h365 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact161 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact171 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have _h368 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h369 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact185 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact172 : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.cwComplexSpace
private theorem fact173 : T2Space TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealDirectSum)))
private theorem fact174 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
private theorem fact175 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  have _h374 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  propLogic161 _ _ _ _ Shared01.fact183 fact173 fact174 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact176 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
private theorem fact177 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact178 : TopologyByExample.HomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact179 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact171 fact178 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact180 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact164 fact177 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact181 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ _ Shared01.fact159 Shared01.fact173 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact182 : ¬(PreconnectedSpace (sp1)) :=
  have _h388 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h389 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic86 _ _ _ fact181 («conditional_rule.product-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact183 : LocallyConnectedSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact184 : ¬(DiscreteTopology TopologyByExample.RealDirectSum) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RealDirectSum)))
private theorem fact185 : ¬(TotallyDisconnectedSpace TopologyByExample.RealDirectSum) :=
  propLogic42 _ _ _ fact183 fact184 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealDirectSum)))
private theorem fact186 : ¬(TotallySeparatedSpace TopologyByExample.RealDirectSum) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact187 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h400 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h401 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic84 _ _ _ fact186 («conditional_rule.product-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact188 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact182 fact187 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact189 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic60 _ _ _ Shared01.fact159 Shared01.fact160 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact190 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  have _h407 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h408 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic204 _ _ _ _ _ Shared01.fact171 fact189 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact191 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact192 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact172 fact191 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact193 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
private theorem fact194 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic14 _ _ fact193 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact195 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact178 fact194 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact196 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h419 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h420 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic80 _ _ _ Shared01.fact174 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact197 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared01.fact159 fact193 («conditional_rule.product-slh-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact198 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h426 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic25 _ _ Shared01.fact181 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact199 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact198 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact200 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic29 _ _ _ Shared01.fact163 fact176 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact201 : T1Space TopologyByExample.RealDirectSum :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealDirectSum)))
private theorem fact202 : T1Space (sp1) :=
  propLogic29 _ _ _ Shared01.fact184 fact201 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact203 : T2Space (sp1) :=
  propLogic29 _ _ _ Shared01.fact183 fact173 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact204 : ¬(CompactSpace (sp1)) :=
  have _h438 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h439 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic86 _ _ _ Shared01.fact165 («conditional_rule.product-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact205 : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_firstCountable
private theorem fact206 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum) :=
  propLogic7 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealDirectSum)))
private theorem fact207 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h444 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h445 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic84 _ _ _ fact206 («conditional_rule.product-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact208 : ¬(DiscreteTopology (sp1)) :=
  have _h448 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  propLogic25 _ _ fact184 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact209 : ¬(Finite (sp1)) :=
  have _h451 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h452 : Nonempty TopologyByExample.RealDirectSum := condition166
  propLogic86 _ _ _ Shared01.fact160 («conditional_rule.product-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact210 : T0Space TopologyByExample.RealDirectSum :=
  propLogic14 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealDirectSum)))
private theorem fact211 : T0Space (sp1) :=
  propLogic29 _ _ _ Shared01.fact182 fact210 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact212 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (sp8)))
private theorem fact213 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact214 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact215 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact216 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact217 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic102 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact218 : ¬(LocallyCompactSpace ℚ) :=
  propLogic13 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact219 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic13 _ _ fact218 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
private theorem fact220 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic8 _ _ _ Shared02.fact176 fact219 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
private theorem fact221 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic31 _ _ fact220 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nonempty ℕ := by
  have h480 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h480
  have h479 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h480
    exact (inferInstance))
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty (sp8) := by
  have h482 : Nonempty (sp8) := inferInstance
  exact h482
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h481 : Nonempty ℕ := condition222
  have _h483 : Nonempty (sp8) := condition223
  propLogic205 _ _ _ Shared01.fact142 fact221 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (sp8)))
private theorem fact225 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared03.fact212 fact8 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (sp8)))
private theorem fact226 : ¬(T1Space (sp5)) :=
  propLogic105 _ _ _ fact9 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (sp8)))
private theorem fact227 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ _ fact225 fact226 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact228 : ¬(PreconnectedSpace (sp5)) :=
  have _h493 : Nonempty ℕ := condition222
  have _h494 : Nonempty (sp8) := condition223
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (sp8)))
private theorem fact229 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h498 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ fact229 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (sp8)))
private theorem fact231 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact228 fact230 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact232 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact233 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact228 fact232 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic38 _ _ _ Shared01.fact140 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact235 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  have _h512 : Nonempty ℚ := condition6
  propLogic31 _ _ Shared02.fact163 («conditional_rule.open-extension-has-isolated-point» (X := (ℚ)))
private theorem fact237 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h514 : Nonempty ℕ := condition222
  have _h515 : Nonempty (sp8) := condition223
  propLogic97 _ _ _ _ Shared03.fact203 fact15 fact236 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (sp8)))
private theorem fact238 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact239 : SecondCountableTopology (sp8) :=
  propLogic33 _ _ Shared02.fact171 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact240 : Countable (sp8) :=
  propLogic33 _ _ Shared02.fact153 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic118 _ _ _ _ _ _ _ Shared01.fact148 fact239 fact240 fact24 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact242 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic105 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (sp8)))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact242 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact244 : ¬(T2Space (sp5)) :=
  propLogic105 _ _ _ fact20 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (sp8)))
private theorem fact245 : ¬(CompactSpace (sp5)) :=
  propLogic94 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (sp8)))
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic105 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (sp8)))
private theorem fact247 : ¬(Finite (sp5)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (sp8)))
private theorem fact248 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic80 _ _ _ Shared01.fact179 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact249 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ Shared01.fact170 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact250 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ Shared01.fact169 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact251 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ Shared01.fact161 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact252 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact253 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic81 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h550 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h551 : Nonempty (sp8) := condition223
  propLogic206 _ _ _ Shared01.fact175 fact221 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact255 : T0Space (sp0) :=
  propLogic89 _ _ _ Shared01.fact182 fact8 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact256 : ¬(T1Space (sp0)) :=
  propLogic84 _ _ _ fact9 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact255 fact256 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact258 : ¬(PreconnectedSpace (sp0)) :=
  have _h561 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h562 : Nonempty (sp8) := condition223
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic84 _ _ _ fact229 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact260 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact261 : ¬(DiscreteTopology (sp0)) :=
  propLogic84 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact262 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact258 fact261 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact263 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic29 _ _ _ Shared01.fact172 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact264 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic84 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact265 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h576 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition165
  have _h577 : Nonempty (sp8) := condition223
  propLogic97 _ _ _ _ Shared01.fact159 fact15 fact236 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact266 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact264 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact267 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic86 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact268 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact267 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact269 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic84 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact270 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact269 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact271 : ¬(T2Space (sp0)) :=
  propLogic84 _ _ _ fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact272 : ¬(CompactSpace (sp0)) :=
  propLogic86 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic84 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact274 : ¬(Finite (sp0)) :=
  propLogic86 _ _ _ Shared01.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (sp8)))
private theorem fact276 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ fact1 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact277 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ fact2 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact278 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact279 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ fact4 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact280 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic81 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact281 : LocallyConnectedSpace Bool :=
  propLogic1 _ _ Shared03.fact35 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition282 : Nonempty Bool := by
  have h613 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h613
  have h612 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h613
    exact (inferInstance))
  exact h612
private theorem fact283 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h614 : Nonempty Bool := condition282
  have _h615 : Nonempty (sp8) := condition223
  propLogic206 _ _ _ fact281 fact221 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Bool)) (Y := (sp8)))
private theorem fact284 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact37 fact8 («conditional_rule.sum-t0» (X := (Bool)) (Y := (sp8)))
private theorem fact285 : ¬(T1Space (sp4)) :=
  propLogic84 _ _ _ fact9 («conditional_rule.sum-t1» (X := (Bool)) (Y := (sp8)))
private theorem fact286 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact287 : ¬(PreconnectedSpace (sp4)) :=
  have _h625 : Nonempty Bool := condition282
  have _h626 : Nonempty (sp8) := condition223
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (sp8)))
private theorem fact288 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic84 _ _ _ fact229 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (sp8)))
private theorem fact289 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact287 fact288 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact290 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact291 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact287 fact290 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact292 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic29 _ _ _ Shared02.fact64 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact293 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact294 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h640 : Nonempty Bool := condition282
  have _h641 : Nonempty (sp8) := condition223
  propLogic97 _ _ _ _ Shared03.fact35 fact15 fact236 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (sp8)))
private theorem fact295 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic157 _ _ _ _ _ _ _ Shared03.fact68 fact239 fact240 fact24 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact297 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic84 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (sp8)))
private theorem fact298 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact297 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact299 : ¬(T2Space (sp4)) :=
  propLogic84 _ _ _ fact20 («conditional_rule.sum-t2» (X := (Bool)) (Y := (sp8)))
private theorem fact300 : CompactSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact43 fact21 («conditional_rule.sum-compact» (X := (Bool)) (Y := (sp8)))
private theorem fact301 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic84 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (sp8)))
private theorem fact302 : ¬(Finite (sp4)) :=
  propLogic84 _ _ _ fact25 («conditional_rule.sum-finite» (X := (Bool)) (Y := (sp8)))
private theorem fact303 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact170 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (ℚ)))
private theorem fact304 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact158 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact305 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact156 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact306 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact148 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact307 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact147 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact308 : ¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ))) :=
  propLogic81 _ _ _ Shared02.fact151 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition309 : Nonempty Unit := by
  have h672 : Nonempty Unit := inferInstance
  exact h672
private theorem fact310 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  have _h673 : Nonempty Unit := condition309
  have _h674 : Nonempty ℚ := condition6
  propLogic206 _ _ _ Shared00.fact172 fact220 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact311 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic13 _ _ fact310 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact312 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact313 : ¬(PreconnectedSpace ((Unit) ⊕ (ℚ))) :=
  have _h682 : Nonempty Unit := condition309
  have _h683 : Nonempty ℚ := condition6
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (ℚ)))
private theorem fact314 : ¬(DiscreteTopology ((Unit) ⊕ (ℚ))) :=
  propLogic84 _ _ _ Shared02.fact154 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact315 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic79 _ _ _ fact313 fact314 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (ℚ))) (h2 := h2))
private theorem fact316 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic29 _ _ _ Shared00.fact170 Shared02.fact160 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact317 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared00.fact174 Shared02.fact169 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact318 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ)) :=
  have _h693 : Nonempty Unit := condition309
  have _h694 : Nonempty ℚ := condition6
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared02.fact163 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (ℚ)))
private theorem fact319 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ)) :=
  propLogic29 _ _ _ Shared00.fact178 Shared02.fact168 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact320 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic157 _ _ _ _ _ _ _ Shared00.fact176 Shared02.fact171 Shared02.fact153 Shared02.fact154 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact321 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ))) :=
  propLogic13 _ _ fact311 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact322 : T1Space ((Unit) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared00.fact181 Shared02.fact174 («conditional_rule.sum-t1» (X := (Unit)) (Y := (ℚ)))
private theorem fact323 : T2Space ((Unit) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared00.fact180 Shared02.fact173 («conditional_rule.sum-t2» (X := (Unit)) (Y := (ℚ)))
private theorem fact324 : ¬(CompactSpace ((Unit) ⊕ (ℚ))) :=
  propLogic84 _ _ _ Shared02.fact150 («conditional_rule.sum-compact» (X := (Unit)) (Y := (ℚ)))
private theorem fact325 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared00.fact173 Shared02.fact161 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (ℚ)))
private theorem fact326 : ¬(Finite ((Unit) ⊕ (ℚ))) :=
  propLogic84 _ _ _ Shared02.fact157 («conditional_rule.sum-finite» (X := (Unit)) (Y := (ℚ)))
private theorem fact327 : T0Space ((Unit) ⊕ (ℚ)) :=
  propLogic89 _ _ _ Shared00.fact179 Shared02.fact175 («conditional_rule.sum-t0» (X := (Unit)) (Y := (ℚ)))
-- 00000000001010000011000: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact9, fact20, fact21, fact22, fact23, fact24, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (791552 : Nat).testBit i.val) :=
  Core.mk_realises 791552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact9) (dec_false fact20) (dec_true fact21) (dec_true fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact8, realises1⟩
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact33, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact45, fact35, fact44, fact46, fact48, fact49, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact35) (dec_false fact44) (dec_false fact46) (dec_true fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact34, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact71, fact61, fact72, fact73, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact61) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact60, realises12⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared01.fact225, Shared01.fact218, Shared01.fact212, fact78, Shared01.fact227, fact79, Shared01.fact208, fact80, fact81, Shared01.fact207, Shared01.fact219, Shared01.fact209, Shared01.fact221, fact82, fact83, fact86, Shared01.fact215, fact85, Shared01.fact216, fact88, fact89, Shared01.fact214, Shared01.fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared01.fact225) (dec_false Shared01.fact218) (dec_false Shared01.fact212) (dec_true fact78) (dec_false Shared01.fact227) (dec_false fact79) (dec_true Shared01.fact208) (dec_false fact80) (dec_false fact81) (dec_true Shared01.fact207) (dec_true Shared01.fact219) (dec_true Shared01.fact209) (dec_false Shared01.fact221) (dec_false fact82) (dec_false fact83) (dec_false fact86) (dec_false Shared01.fact215) (dec_false fact85) (dec_false Shared01.fact216) (dec_true fact88) (dec_false fact89) (dec_false Shared01.fact214) (dec_false Shared01.fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared01.fact206, realises76⟩
-- 00010000001010000001000: closed-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact100, fact101, fact102, fact110, fact111, fact114, fact103, fact116, fact119, fact123, fact126, fact122, fact127, fact113, fact129, fact99, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (529416 : Nat).testBit i.val) :=
  Core.mk_realises 529416 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact110) (dec_true fact111) (dec_false fact114) (dec_true fact103) (dec_false fact116) (dec_false fact119) (dec_false fact123) (dec_false fact126) (dec_false fact122) (dec_false fact127) (dec_true fact113) (dec_false fact129) (dec_false fact99) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact115, realises97⟩
-- 00010000001010000011000: open-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact142, fact143, fact144, fact148, fact149, fact141, fact145, fact152, fact155, fact160, fact140, fact159, fact137, fact161, fact163, fact151, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (791560 : Nat).testBit i.val) :=
  Core.mk_realises 791560 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact148) (dec_true fact149) (dec_false fact141) (dec_true fact145) (dec_false fact152) (dec_false fact155) (dec_false fact160) (dec_false fact140) (dec_false fact159) (dec_true fact137) (dec_true fact161) (dec_false fact163) (dec_false fact151) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact138, realises103⟩
-- 00000011001101111100000: product(discrete-ordinal-limit-successors, real-direct-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) := ⟨fact167, fact168, fact169, fact170, fact171, fact175, fact179, fact180, fact188, fact190, fact192, fact195, fact196, fact197, fact199, fact200, fact202, fact203, fact204, fact182, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)) = (fun i ↦ (257216 : Nat).testBit i.val) :=
  Core.mk_realises 257216 (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact175) (dec_true fact179) (dec_true fact180) (dec_false fact188) (dec_false fact190) (dec_true fact192) (dec_true fact195) (dec_false fact196) (dec_true fact197) (dec_true fact199) (dec_true fact200) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact182) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)), inferInstance, fact211, realises112⟩
-- 00000000001010000000000: sum(discrete-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact224, fact227, fact231, fact233, fact234, fact235, fact237, fact238, fact241, fact243, fact226, fact244, fact245, fact228, fact246, fact232, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (5120 : Nat).testBit i.val) :=
  Core.mk_realises 5120 (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact224) (dec_false fact227) (dec_false fact231) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_true fact237) (dec_false fact238) (dec_false fact241) (dec_false fact243) (dec_false fact226) (dec_false fact244) (dec_false fact245) (dec_false fact228) (dec_false fact246) (dec_false fact232) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5120 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact225, realises147⟩
-- 00000000001010100000000: sum(discrete-ordinal-limit-successors, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact257, fact260, fact262, fact263, fact264, fact265, fact266, fact268, fact270, fact256, fact271, fact272, fact258, fact273, fact261, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (21504 : Nat).testBit i.val) :=
  Core.mk_realises 21504 (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact257) (dec_false fact260) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_true fact268) (dec_false fact270) (dec_false fact256) (dec_false fact271) (dec_false fact272) (dec_false fact258) (dec_false fact273) (dec_false fact261) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact255, realises151⟩
-- 00000000001010000010000: sum(finite-discrete, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact283, fact286, fact289, fact291, fact292, fact293, fact294, fact295, fact296, fact298, fact285, fact299, fact300, fact287, fact301, fact290, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (267264 : Nat).testBit i.val) :=
  Core.mk_realises 267264 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact283) (dec_false fact286) (dec_false fact289) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact285) (dec_false fact299) (dec_true fact300) (dec_false fact287) (dec_false fact301) (dec_false fact290) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267264 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact284, realises156⟩
-- 00000000001111001100100: sum(one-point-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ)))) ∧ (T1Space ((Unit) ⊕ (ℚ))) ∧ (T2Space ((Unit) ⊕ (ℚ))) ∧ (¬(CompactSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (ℚ)))) ∧ (¬(Finite ((Unit) ⊕ (ℚ)))) := ⟨fact303, fact304, fact305, fact306, fact307, fact308, fact310, fact311, fact312, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact313, fact325, fact314, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((Unit) ⊕ (ℚ)) = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  Core.mk_realises 1260544 (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact313) (dec_true fact325) (dec_false fact314) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (ℚ)), inferInstance, fact327, realises169⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
