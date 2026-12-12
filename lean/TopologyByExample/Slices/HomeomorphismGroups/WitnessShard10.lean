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
  propLogic74 _ _ Shared03.fact221 («conditional_rule.open-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic74 _ _ Shared03.fact209 («conditional_rule.open-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic74 _ _ Shared03.fact207 («conditional_rule.open-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic74 _ _ Shared03.fact199 («conditional_rule.open-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic74 _ _ Shared03.fact198 («conditional_rule.open-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic74 _ _ Shared03.fact202 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic141 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp8) :=
  propLogic60 _ _ Shared03.fact226 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp8)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic60 _ _ Shared03.fact211 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic142 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  propLogic73 _ («conditional_rule.open-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic180 _ _ Shared03.fact223 («conditional_rule.open-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(CompletelyRegularSpace (sp8)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact20 : ¬(T2Space (sp8)) :=
  have _h46 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact21 : CompactSpace (sp8) :=
  propLogic73 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact22 : PreconnectedSpace (sp8) :=
  propLogic73 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h53 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
private theorem fact24 : ¬(DiscreteTopology (sp8)) :=
  have _h56 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
private theorem fact25 : ¬(Finite (sp8)) :=
  propLogic74 _ _ Shared03.fact208 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic74 _ _ Shared01.fact221 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact27 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ Shared01.fact211 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ Shared01.fact206 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ Shared01.fact194 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ Shared01.fact193 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact31 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic60 _ _ Shared01.fact197 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty ℝ := by
  have h73 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h73
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h74 : Nonempty ℝ := condition32
  propLogic141 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact34 : T0Space (sp6) :=
  propLogic60 _ _ Shared01.fact226 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact35 : ¬(T1Space (sp6)) :=
  have _h80 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact38 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic60 _ _ Shared01.fact212 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact40 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h90 : Nonempty ℝ := condition32
  propLogic142 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact41 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic73 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact42 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h97 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact44 : ¬(T2Space (sp6)) :=
  have _h101 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic16 _ _ _ fact34 fact44 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp6)))
private theorem fact46 : ¬(CompactSpace (sp6)) :=
  propLogic74 _ _ Shared01.fact196 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact47 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic73 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact48 : PreconnectedSpace (sp6) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp6)))
private theorem fact50 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h114 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact51 : ¬(DiscreteTopology (sp6)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp6)))
private theorem fact52 : ¬(Finite (sp6)) :=
  propLogic74 _ _ Shared01.fact210 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic74 _ _ Shared01.fact221 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic74 _ _ Shared01.fact211 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact55 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic74 _ _ Shared01.fact206 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic74 _ _ Shared01.fact194 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic74 _ _ Shared01.fact193 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact58 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic60 _ _ Shared01.fact197 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h132 : Nonempty ℝ := condition32
  propLogic141 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact60 : T0Space (sp7) :=
  propLogic60 _ _ Shared01.fact226 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact61 : ¬(T1Space (sp7)) :=
  have _h138 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic16 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact64 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact65 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic60 _ _ Shared01.fact212 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  have _h148 : Nonempty ℝ := condition32
  propLogic142 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact67 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic73 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h155 : Nonempty ℝ := condition32
  propLogic180 _ _ Shared01.fact223 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact70 : ¬(CompletelyRegularSpace (sp7)) :=
  have _h159 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact72 : ¬(T2Space (sp7)) :=
  have _h163 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact73 : CompactSpace (sp7) :=
  propLogic73 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact74 : PreconnectedSpace (sp7) :=
  propLogic73 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h170 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact76 : ¬(DiscreteTopology (sp7)) :=
  have _h173 : Nonempty ℝ := condition32
  propLogic80 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact77 : ¬(Finite (sp7)) :=
  propLogic74 _ _ Shared01.fact210 («conditional_rule.open-extension-finite» (X := (ℝ)))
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
  have h177 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic145 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact150 fact78 Shared02.fact165 h178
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
  have h179 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 Shared02.fact156 h180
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
  have h181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact78 Shared02.fact147 Shared02.fact155 h182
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
  have h183 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact78 Shared02.fact147 Shared02.fact155 h184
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
  have h185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic68 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact151 fact78 Shared02.fact154 h186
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
  have h188 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic51 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact84 Shared02.fact161 h189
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
  have h187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 fact85 h190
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
  have h192 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact164 h193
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
  have h191 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact87 h194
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
  have h195 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact85 h196
  exact h195
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic94 _ _ _ Shared03.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (sp8)))
private theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic94 _ _ _ Shared03.fact147 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact92 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic94 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact93 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic94 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic94 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact95 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic100 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (sp8)))
private theorem fact96 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ Shared03.fact218 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
private theorem fact97 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic21 _ _ _ Shared03.fact227 fact96 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
private theorem fact98 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic74 _ _ fact97 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nonempty ℕ := by
  have h217 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h217
  have h216 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h217
    exact (inferInstance))
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty (sp8) := by
  have h219 : Nonempty (sp8) := inferInstance
  exact h219
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h218 : Nonempty ℕ := condition99
  have _h220 : Nonempty (sp8) := condition100
  propLogic198 _ _ _ Shared03.fact151 fact98 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (sp8)))
private theorem fact102 : T0Space (sp5) :=
  propLogic97 _ _ _ Shared03.fact159 fact8 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (sp8)))
private theorem fact103 : ¬(T1Space (sp5)) :=
  propLogic103 _ _ _ fact9 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (sp8)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic16 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact105 : ¬(PreconnectedSpace (sp5)) :=
  have _h230 : Nonempty ℕ := condition99
  have _h231 : Nonempty (sp8) := condition100
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (sp8)))
private theorem fact106 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h235 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
private theorem fact107 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic103 _ _ _ fact106 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (sp8)))
private theorem fact108 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact105 fact107 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact109 : ¬(DiscreteTopology (sp5)) :=
  propLogic103 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact105 fact109 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic39 _ _ _ Shared03.fact149 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact112 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic103 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (sp8)))
private theorem fact113 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  have _h249 : Nonempty ℚ := condition6
  propLogic74 _ _ Shared03.fact214 («conditional_rule.open-extension-has-isolated-point» (X := (ℚ)))
private theorem fact114 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h251 : Nonempty ℕ := condition99
  have _h252 : Nonempty (sp8) := condition100
  propLogic99 _ _ _ _ Shared03.fact133 fact15 fact113 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (sp8)))
private theorem fact115 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact116 : SecondCountableTopology (sp8) :=
  propLogic60 _ _ Shared03.fact222 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact117 : Countable (sp8) :=
  propLogic60 _ _ Shared03.fact204 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact118 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic118 _ _ _ _ _ _ _ Shared03.fact157 fact116 fact117 fact24 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (sp8)))
private theorem fact119 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic103 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (sp8)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact121 : ¬(T2Space (sp5)) :=
  propLogic103 _ _ _ fact20 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (sp8)))
private theorem fact122 : ¬(CompactSpace (sp5)) :=
  propLogic96 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (sp8)))
private theorem fact123 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic103 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (sp8)))
private theorem fact124 : ¬(Finite (sp5)) :=
  propLogic96 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (sp8)))
private theorem fact125 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic88 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (sp8)))
private theorem fact126 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ fact1 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact127 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ fact2 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact128 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ fact4 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact130 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic78 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (sp8)))
private theorem fact131 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ Shared01.fact39 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition132 : Nonempty Bool := by
  have h290 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h290
  have h289 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h290
    exact (inferInstance))
  exact h289
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h291 : Nonempty Bool := condition132
  have _h292 : Nonempty (sp8) := condition100
  propLogic199 _ _ _ fact131 fact98 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Bool)) (Y := (sp8)))
private theorem fact134 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared01.fact41 fact8 («conditional_rule.sum-t0» (X := (Bool)) (Y := (sp8)))
private theorem fact135 : ¬(T1Space (sp4)) :=
  propLogic83 _ _ _ fact9 («conditional_rule.sum-t1» (X := (Bool)) (Y := (sp8)))
private theorem fact136 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic16 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact137 : ¬(PreconnectedSpace (sp4)) :=
  have _h302 : Nonempty Bool := condition132
  have _h303 : Nonempty (sp8) := condition100
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (sp8)))
private theorem fact138 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic83 _ _ _ fact106 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (sp8)))
private theorem fact139 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact137 fact138 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact140 : ¬(DiscreteTopology (sp4)) :=
  propLogic83 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact141 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact137 fact140 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact142 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared01.fact126 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact143 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (sp8)))
private theorem fact144 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h317 : Nonempty Bool := condition132
  have _h318 : Nonempty (sp8) := condition100
  propLogic99 _ _ _ _ Shared01.fact39 fact15 fact113 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (sp8)))
private theorem fact145 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact143 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic148 _ _ _ _ _ _ _ Shared01.fact72 fact116 fact117 fact24 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (sp8)))
private theorem fact147 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic83 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (sp8)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact149 : ¬(T2Space (sp4)) :=
  propLogic83 _ _ _ fact20 («conditional_rule.sum-t2» (X := (Bool)) (Y := (sp8)))
private theorem fact150 : CompactSpace (sp4) :=
  propLogic87 _ _ _ Shared01.fact47 fact21 («conditional_rule.sum-compact» (X := (Bool)) (Y := (sp8)))
private theorem fact151 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic83 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (sp8)))
private theorem fact152 : ¬(Finite (sp4)) :=
  propLogic83 _ _ _ fact25 («conditional_rule.sum-finite» (X := (Bool)) (Y := (sp8)))
private theorem fact153 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact83 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact154 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ Shared02.fact74 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact155 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ Shared02.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact156 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ Shared02.fact65 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact157 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact158 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic78 _ _ _ fact5 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h350 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h350
  have h351 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h350
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h351
  have h349 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h350
    let h_infinite := h351
    exact (inferInstance))
  exact h349
private theorem fact160 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h352 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h353 : Nonempty (sp8) := condition100
  propLogic199 _ _ _ Shared02.fact79 fact98 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact161 : T0Space (sp0) :=
  propLogic87 _ _ _ Shared02.fact86 fact8 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact162 : ¬(T1Space (sp0)) :=
  propLogic83 _ _ _ fact9 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact164 : ¬(PreconnectedSpace (sp0)) :=
  have _h363 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h364 : Nonempty (sp8) := condition100
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact165 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact106 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact166 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact164 fact165 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact167 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ fact24 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact168 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact164 fact167 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact169 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ _ Shared02.fact76 fact13 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact170 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact171 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h378 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h379 : Nonempty (sp8) := condition100
  propLogic99 _ _ _ _ Shared02.fact63 fact15 fact113 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact172 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact173 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact174 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact173 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact175 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic83 _ _ _ fact18 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact177 : ¬(T2Space (sp0)) :=
  propLogic83 _ _ _ fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact178 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic83 _ _ _ fact23 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact180 : ¬(Finite (sp0)) :=
  propLogic81 _ _ _ Shared02.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (sp8)))
private theorem fact181 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact221 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (ℚ)))
private theorem fact182 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact209 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact183 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact207 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact184 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact199 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact185 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact198 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem fact186 : ¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ))) :=
  propLogic78 _ _ _ Shared03.fact202 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty Unit := by
  have h412 : Nonempty Unit := inferInstance
  exact h412
private theorem fact188 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  have _h413 : Nonempty Unit := condition187
  have _h414 : Nonempty ℚ := condition6
  propLogic199 _ _ _ Shared00.fact206 fact97 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact189 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic2 _ _ fact188 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact190 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact191 : ¬(PreconnectedSpace ((Unit) ⊕ (ℚ))) :=
  have _h422 : Nonempty Unit := condition187
  have _h423 : Nonempty ℚ := condition6
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (ℚ)))
private theorem fact192 : ¬(DiscreteTopology ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared03.fact205 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact193 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic84 _ _ _ fact191 fact192 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (ℚ))) (h2 := h2))
private theorem fact194 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic38 _ _ _ Shared00.fact204 Shared03.fact211 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact195 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogic87 _ _ _ Shared00.fact208 Shared03.fact220 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact196 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ)) :=
  have _h433 : Nonempty Unit := condition187
  have _h434 : Nonempty ℚ := condition6
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 Shared03.fact214 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (ℚ)))
private theorem fact197 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ)) :=
  propLogic38 _ _ _ Shared00.fact212 Shared03.fact219 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact198 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic148 _ _ _ _ _ _ _ Shared00.fact210 Shared03.fact222 Shared03.fact204 Shared03.fact205 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ))) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem fact200 : T1Space ((Unit) ⊕ (ℚ)) :=
  propLogic87 _ _ _ Shared00.fact215 Shared03.fact225 («conditional_rule.sum-t1» (X := (Unit)) (Y := (ℚ)))
private theorem fact201 : T2Space ((Unit) ⊕ (ℚ)) :=
  propLogic87 _ _ _ Shared00.fact214 Shared03.fact224 («conditional_rule.sum-t2» (X := (Unit)) (Y := (ℚ)))
private theorem fact202 : ¬(CompactSpace ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared03.fact201 («conditional_rule.sum-compact» (X := (Unit)) (Y := (ℚ)))
private theorem fact203 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ)) :=
  propLogic87 _ _ _ Shared00.fact207 Shared03.fact212 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (ℚ)))
private theorem fact204 : ¬(Finite ((Unit) ⊕ (ℚ))) :=
  propLogic83 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (Unit)) (Y := (ℚ)))
private theorem fact205 : T0Space ((Unit) ⊕ (ℚ)) :=
  propLogic87 _ _ _ Shared00.fact213 Shared03.fact226 («conditional_rule.sum-t0» (X := (Unit)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.RealDirectSum := by
  have h456 : Nonempty TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.nonempty
  exact h456
private theorem fact207 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h455 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h457 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact83 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact208 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  have _h460 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h461 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact74 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact209 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  have _h464 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h465 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact73 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact210 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  have _h468 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h469 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact65 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact211 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have _h472 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h473 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact89 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact212 : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.cwComplexSpace
private theorem fact213 : T2Space TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealDirectSum)))
private theorem fact214 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
private theorem fact215 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  have _h478 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  propLogic158 _ _ _ _ Shared02.fact87 fact213 fact214 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact216 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
private theorem fact217 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact218 : TopologyByExample.HomogeneousSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealDirectSum)))
private theorem fact219 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact75 fact218 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact220 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact68 fact217 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact221 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic16 _ _ _ Shared02.fact63 Shared02.fact77 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact222 : ¬(PreconnectedSpace (sp1)) :=
  have _h492 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h493 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic81 _ _ _ fact221 («conditional_rule.product-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact223 : LocallyConnectedSpace TopologyByExample.RealDirectSum :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact224 : ¬(DiscreteTopology TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RealDirectSum)))
private theorem fact225 : ¬(TotallyDisconnectedSpace TopologyByExample.RealDirectSum) :=
  propLogic53 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealDirectSum)))
private theorem fact226 : ¬(TotallySeparatedSpace TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealDirectSum)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp1)) :=
  have _h504 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h505 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic83 _ _ _ fact226 («conditional_rule.product-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact228 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact222 fact227 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact229 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic51 _ _ _ Shared02.fact63 Shared02.fact64 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact230 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  have _h511 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h512 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic200 _ _ _ _ _ Shared02.fact75 fact229 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact231 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact232 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact76 fact231 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact233 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
private theorem fact234 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealDirectSum)))
private theorem fact235 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact82 fact234 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact236 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h523 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h524 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic88 _ _ _ Shared02.fact78 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact237 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic128 _ _ _ _ _ Shared02.fact63 fact233 («conditional_rule.product-slh-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact238 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h530 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic72 _ _ Shared02.fact85 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact239 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact238 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact240 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic38 _ _ _ Shared02.fact67 fact216 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact241 : T1Space TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealDirectSum)))
private theorem fact242 : T1Space (sp1) :=
  propLogic38 _ _ _ Shared02.fact88 fact241 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact243 : T2Space (sp1) :=
  propLogic38 _ _ _ Shared02.fact87 fact213 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact244 : ¬(CompactSpace (sp1)) :=
  have _h542 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h543 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic81 _ _ _ Shared02.fact69 («conditional_rule.product-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact245 : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) := TopologyByExample.RealDirectSum.not_firstCountable
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealDirectSum)))
private theorem fact247 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h548 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h549 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic83 _ _ _ fact246 («conditional_rule.product-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact248 : ¬(DiscreteTopology (sp1)) :=
  have _h552 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  propLogic72 _ _ fact224 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact249 : ¬(Finite (sp1)) :=
  have _h555 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition159
  have _h556 : Nonempty TopologyByExample.RealDirectSum := condition206
  propLogic81 _ _ _ Shared02.fact64 («conditional_rule.product-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
private theorem fact250 : T0Space TopologyByExample.RealDirectSum :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealDirectSum)))
private theorem fact251 : T0Space (sp1) :=
  propLogic38 _ _ _ Shared02.fact86 fact250 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.RealDirectSum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h563 : ((TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h562 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic74 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact166 h563
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h565 : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h564 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact159 h565
  exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
  have h567 : ((TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h566 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact153 h567
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := by
  have h569 : ((TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h568 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := propLogic60 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact78 h569
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h571 : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h570 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact168 h571
  exact h570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := by
  have h573 : ((TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h572 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := propLogic74 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact79 h573
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : TopologyByExample.HasIsolatedPoint (sp2) := by
  have h576 : (((TopologyByExample.HasIsolatedPoint (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp2))))
  have h575 : TopologyByExample.HasIsolatedPoint (sp2) := propLogic73 (TopologyByExample.HasIsolatedPoint (sp2)) h576
  exact h575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h580 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h579 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic53 (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact149 Shared02.fact155 h580
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h581 : ((TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h578 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic74 (TopologyByExample.ScatteredSpace (sp2)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact259 h581
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(DiscreteTopology (sp2)) := by
  have h582 : (DiscreteTopology (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h577 : ¬(DiscreteTopology (sp2)) := propLogic2 (DiscreteTopology (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact260 h582
  exact h577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := by
  have h583 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.HasIsolatedPoint (sp2) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h574 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := propLogic25 (DiscreteTopology (sp2)) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact258 fact261 h583
  exact h574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h585 : (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp2))
  have h584 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact255 fact256 h585
  exact h584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h587 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h586 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact263 h587
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := by
  have h590 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h589 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) h590
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h596 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h595 : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact164 h596
  exact h595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h598 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h597 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact84 h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h599 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h594 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic201 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 fact266 fact267 fact259 h599
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h600 : (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X)) → (Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.RealLayeredSpace.X)
  have h593 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic202 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact156 fact268 Shared02.fact158 h600
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := by
  have h601 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp2)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h592 : ¬(TopologyByExample.BiconnectedSpace (sp2)) := propLogic137 (TopologyByExample.BiconnectedSpace (sp2)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact88 fact269 h601
  exact h592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(Subsingleton (sp2)) := by
  have h602 : (Subsingleton (sp2)) → (TopologyByExample.BiconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp2))
  have h591 : ¬(Subsingleton (sp2)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp2)) (Subsingleton (sp2)) fact270 h602
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
  have h603 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h588 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact265 fact271 h603
  exact h588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h605 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h604 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact160 h605
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : TopologyByExample.PathPreconnectedSpace (sp2) := by
  have h609 : (((TopologyByExample.PathPreconnectedSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp2))))
  have h608 : TopologyByExample.PathPreconnectedSpace (sp2) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp2)) h609
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : PreconnectedSpace (sp2) := by
  have h610 : (TopologyByExample.PathPreconnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h607 : PreconnectedSpace (sp2) := propLogic1 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) fact274 h610
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := by
  have h611 : (TopologyByExample.OpenOrbitsSpace (sp2)) → (PreconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace (sp2) := h1
    let : PreconnectedSpace (sp2) := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h606 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := propLogic65 (PreconnectedSpace (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact275 fact262 h611
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : T0Space (sp2) := by
  have h614 : ((T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp2)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h613 : T0Space (sp2) := propLogic60 (T0Space (sp2)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h615 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h612 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) fact255 fact277 fact261 h615
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : TopologicalSpace.SeparableSpace (sp2) := by
  have h618 : (((TopologicalSpace.SeparableSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (sp2))))
  have h617 : TopologicalSpace.SeparableSpace (sp2) := propLogic73 (TopologicalSpace.SeparableSpace (sp2)) h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(Countable (sp2)) := by
  have h620 : ((Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h619 : ¬(Countable (sp2)) := propLogic74 (Countable (sp2)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact154 h620
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h621 : (TopologicalSpace.SeparableSpace (sp2)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (Countable (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp2) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp2))
  have h616 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic68 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact279 fact255 fact280 h621
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h626 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h625 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic65 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact87 Shared02.fact161 h626
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := by
  have h627 : (((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp2)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h624 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) := propLogic72 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact282 h627
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(T2Space (sp2)) := by
  have h628 : (T2Space (sp2)) → (TopologyByExample.PathPreconnectedSpace (sp2)) → (TopologyByExample.ArcConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T2Space (sp2) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp2))
  have h623 : ¬(T2Space (sp2)) := propLogic25 (TopologyByExample.ArcConnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) (T2Space (sp2)) fact274 fact283 h628
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h629 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h622 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact277 fact284 h629
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h633 : (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h632 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic41 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact150 Shared02.fact156 h633
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.DSpace (sp2)) := by
  have h634 : ((TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp2)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h631 : ¬(TopologyByExample.DSpace (sp2)) := propLogic74 (TopologyByExample.DSpace (sp2)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact286 h634
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(T1Space (sp2)) := by
  have h635 : (T1Space (sp2)) → (TopologyByExample.DSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp2))
  have h630 : ¬(T1Space (sp2)) := propLogic4 (TopologyByExample.DSpace (sp2)) (T1Space (sp2)) fact287 h635
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(CompactSpace (sp2)) := by
  have h637 : ((CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h636 : ¬(CompactSpace (sp2)) := propLogic74 (CompactSpace (sp2)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact157 h637
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(SecondCountableTopology (sp2)) := by
  have h640 : ((SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-second-countable» (X := X) : (SecondCountableTopology (sp2)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h639 : ¬(SecondCountableTopology (sp2)) := propLogic74 (SecondCountableTopology (sp2)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact167 h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h641 : (TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.SeparableSpace (sp2)) → (SecondCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    let : TopologicalSpace.SeparableSpace (sp2) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp2))
  have h638 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic3 (TopologicalSpace.MetrizableSpace (sp2)) (SecondCountableTopology (sp2)) (TopologicalSpace.SeparableSpace (sp2)) fact279 fact290 h641
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(Finite (sp2)) := by
  have h643 : ((Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h642 : ¬(Finite (sp2)) := propLogic74 (Finite (sp2)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact158 h643
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h645 : ((TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h644 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic74 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact166 h645
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h647 : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h646 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact159 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h649 : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h648 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic74 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact153 h649
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h651 : ((TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h650 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic60 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact78 h651
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h653 : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h652 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact168 h653
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h655 : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h654 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic74 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact79 h655
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : CompactSpace (sp3) := by
  have h659 : (((CompactSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp3))))
  have h658 : CompactSpace (sp3) := propLogic73 (CompactSpace (sp3)) h659
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : T0Space (sp3) := by
  have h661 : ((T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h660 : T0Space (sp3) := propLogic60 (T0Space (sp3)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.DSpace (sp3)) := by
  have h664 : ((TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h663 : ¬(TopologyByExample.DSpace (sp3)) := propLogic74 (TopologyByExample.DSpace (sp3)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact286 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(T1Space (sp3)) := by
  have h665 : (T1Space (sp3)) → (TopologyByExample.DSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp3))
  have h662 : ¬(T1Space (sp3)) := propLogic4 (TopologyByExample.DSpace (sp3)) (T1Space (sp3)) fact301 h665
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := by
  have h666 : (CompactSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) → (T1Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : T0Space (sp3) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp3) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp3))
  have h657 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := propLogic42 (CompactSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) (T0Space (sp3)) (T1Space (sp3)) fact299 fact300 fact302 h666
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h667 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h656 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) fact303 h667
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h669 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h668 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact296 fact297 h669
  exact h668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h671 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h670 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact305 h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := by
  have h674 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h673 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) h674
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := by
  have h677 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h676 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := propLogic137 (TopologyByExample.BiconnectedSpace (sp3)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact88 fact269 h677
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(Subsingleton (sp3)) := by
  have h678 : (Subsingleton (sp3)) → (TopologyByExample.BiconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp3))
  have h675 : ¬(Subsingleton (sp3)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp3)) (Subsingleton (sp3)) fact308 h678
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h679 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h672 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact307 fact309 h679
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h681 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h680 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact160 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h685 : ((TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h684 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic74 (TopologyByExample.ScatteredSpace (sp3)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact259 h685
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(DiscreteTopology (sp3)) := by
  have h686 : (DiscreteTopology (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3))
  have h683 : ¬(DiscreteTopology (sp3)) := propLogic2 (DiscreteTopology (sp3)) (TopologyByExample.ScatteredSpace (sp3)) fact312 h686
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h687 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h682 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact296 fact300 fact313 h687
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : TopologicalSpace.SeparableSpace (sp3) := by
  have h690 : ((TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-separable» (X := X) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h689 : TopologicalSpace.SeparableSpace (sp3) := propLogic60 (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact151 h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(Countable (sp3)) := by
  have h692 : ((Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h691 : ¬(Countable (sp3)) := propLogic74 (Countable (sp3)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact154 h692
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h693 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Countable (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp3))
  have h688 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic68 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact315 fact296 fact316 h693
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h699 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.well-filtered-t0-implies-d-space» (X := X) : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h698 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic53 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact147 fact286 h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h700 : (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.sober-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h697 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact318 h700
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.SoberSpace (sp3)) := by
  have h701 : ((TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h696 : ¬(TopologyByExample.SoberSpace (sp3)) := propLogic74 (TopologyByExample.SoberSpace (sp3)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact319 h701
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(T2Space (sp3)) := by
  have h702 : (T2Space (sp3)) → (TopologyByExample.SoberSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T2Space (sp3) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp3))
  have h695 : ¬(T2Space (sp3)) := propLogic4 (TopologyByExample.SoberSpace (sp3)) (T2Space (sp3)) fact320 h702
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h703 : (T0Space (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : T0Space (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp3))
  have h694 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (T0Space (sp3)) (T2Space (sp3)) fact300 fact321 h703
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : PreconnectedSpace (sp3) := by
  have h705 : (((PreconnectedSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp3))))
  have h704 : PreconnectedSpace (sp3) := propLogic73 (PreconnectedSpace (sp3)) h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(SecondCountableTopology (sp3)) := by
  have h708 : ((SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-second-countable» (X := X) : (SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h707 : ¬(SecondCountableTopology (sp3)) := propLogic74 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact167 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h709 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h706 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic3 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact315 fact324 h709
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(Finite (sp3)) := by
  have h711 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h710 : ¬(Finite (sp3)) := propLogic74 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact158 h711
  exact h710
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
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared02.fact166, Shared02.fact159, Shared02.fact153, fact78, Shared02.fact168, fact79, Shared02.fact149, fact80, fact81, Shared02.fact148, Shared02.fact160, Shared02.fact150, Shared02.fact162, fact82, fact83, fact86, Shared02.fact156, fact85, Shared02.fact157, fact88, fact89, Shared02.fact155, Shared02.fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared02.fact166) (dec_false Shared02.fact159) (dec_false Shared02.fact153) (dec_true fact78) (dec_false Shared02.fact168) (dec_false fact79) (dec_true Shared02.fact149) (dec_false fact80) (dec_false fact81) (dec_true Shared02.fact148) (dec_true Shared02.fact160) (dec_true Shared02.fact150) (dec_false Shared02.fact162) (dec_false fact82) (dec_false fact83) (dec_false fact86) (dec_false Shared02.fact156) (dec_false fact85) (dec_false Shared02.fact157) (dec_true fact88) (dec_false fact89) (dec_false Shared02.fact155) (dec_false Shared02.fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared02.fact147, realises76⟩
-- 00000000001010000000000: sum(discrete-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact101, fact104, fact108, fact110, fact111, fact112, fact114, fact115, fact118, fact120, fact103, fact121, fact122, fact105, fact123, fact109, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (5120 : Nat).testBit i.val) :=
  Core.mk_realises 5120 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact101) (dec_false fact104) (dec_false fact108) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_true fact114) (dec_false fact115) (dec_false fact118) (dec_false fact120) (dec_false fact103) (dec_false fact121) (dec_false fact122) (dec_false fact105) (dec_false fact123) (dec_false fact109) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5120 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact102, realises99⟩
-- 00000000001010000010000: sum(finite-discrete, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact133, fact136, fact139, fact141, fact142, fact143, fact144, fact145, fact146, fact148, fact135, fact149, fact150, fact137, fact151, fact140, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (267264 : Nat).testBit i.val) :=
  Core.mk_realises 267264 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact136) (dec_false fact139) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact135) (dec_false fact149) (dec_true fact150) (dec_false fact137) (dec_false fact151) (dec_false fact140) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267264 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact134, realises100⟩
-- 00000000001010100000000: sum(discrete-ordinal-limit-successors, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact153, fact154, fact155, fact156, fact157, fact158, fact160, fact163, fact166, fact168, fact169, fact170, fact171, fact172, fact174, fact176, fact162, fact177, fact178, fact164, fact179, fact167, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (21504 : Nat).testBit i.val) :=
  Core.mk_realises 21504 (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_false fact163) (dec_false fact166) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_true fact174) (dec_false fact176) (dec_false fact162) (dec_false fact177) (dec_false fact178) (dec_false fact164) (dec_false fact179) (dec_false fact167) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact161, realises103⟩
-- 00000000001111001100100: sum(one-point-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ)))) ∧ (T1Space ((Unit) ⊕ (ℚ))) ∧ (T2Space ((Unit) ⊕ (ℚ))) ∧ (¬(CompactSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (ℚ)))) ∧ (¬(Finite ((Unit) ⊕ (ℚ)))) := ⟨fact181, fact182, fact183, fact184, fact185, fact186, fact188, fact189, fact190, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact191, fact203, fact192, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((Unit) ⊕ (ℚ)) = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  Core.mk_realises 1260544 (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_false fact191) (dec_true fact203) (dec_false fact192) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (ℚ)), inferInstance, fact205, realises116⟩
-- 00000011001101111100000: product(discrete-ordinal-limit-successors, real-direct-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)))) := ⟨fact207, fact208, fact209, fact210, fact211, fact215, fact219, fact220, fact228, fact230, fact232, fact235, fact236, fact237, fact239, fact240, fact242, fact243, fact244, fact222, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)) = (fun i ↦ (257216 : Nat).testBit i.val) :=
  Core.mk_realises 257216 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact215) (dec_true fact219) (dec_true fact220) (dec_false fact228) (dec_false fact230) (dec_true fact232) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_true fact239) (dec_true fact240) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact222) (dec_false fact247) (dec_false fact248) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) × (TopologyByExample.RealDirectSum)), inferInstance, fact251, realises120⟩
-- 00010000001010000001000: closed-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact262, fact263, fact264, fact272, fact273, fact276, fact265, fact278, fact281, fact285, fact288, fact284, fact289, fact275, fact291, fact261, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (529416 : Nat).testBit i.val) :=
  Core.mk_realises 529416 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact272) (dec_true fact273) (dec_false fact276) (dec_true fact265) (dec_false fact278) (dec_false fact281) (dec_false fact285) (dec_false fact288) (dec_false fact284) (dec_false fact289) (dec_true fact275) (dec_false fact291) (dec_false fact261) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact277, realises162⟩
-- 00010000001010000011000: open-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact304, fact305, fact306, fact310, fact311, fact303, fact307, fact314, fact317, fact322, fact302, fact321, fact299, fact323, fact325, fact313, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (791560 : Nat).testBit i.val) :=
  Core.mk_realises 791560 (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact310) (dec_true fact311) (dec_false fact303) (dec_true fact307) (dec_false fact314) (dec_false fact317) (dec_false fact322) (dec_false fact302) (dec_false fact321) (dec_true fact299) (dec_true fact323) (dec_false fact325) (dec_false fact313) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact300, realises163⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
