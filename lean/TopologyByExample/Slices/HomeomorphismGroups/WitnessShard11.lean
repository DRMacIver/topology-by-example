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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp1 := (Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp2 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp3 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
private noncomputable abbrev sp4 := (TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (ℝ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic43 _ _ Shared01.fact247 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic43 _ _ Shared01.fact237 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic43 _ _ Shared01.fact232 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic43 _ _ Shared01.fact221 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic43 _ _ Shared01.fact220 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic26 _ _ fact5 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h15 : Nonempty ℝ := condition7
  propLogic154 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact9 : T0Space (sp5) :=
  propLogic26 _ _ Shared01.fact251 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact10 : ¬(T1Space (sp5)) :=
  have _h21 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic26 _ _ Shared01.fact238 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h31 : Nonempty ℝ := condition7
  propLogic155 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact18 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h38 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact19 : ¬(T2Space (sp5)) :=
  have _h42 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ _ fact9 fact19 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp5)))
private theorem fact21 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ Shared01.fact223 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact22 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic42 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact23 : PreconnectedSpace (sp5) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact24 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp5)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h55 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact26 : ¬(DiscreteTopology (sp5)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp5)))
private theorem fact27 : ¬(Finite (sp5)) :=
  propLogic43 _ _ Shared01.fact236 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic43 _ _ Shared01.fact247 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic43 _ _ Shared01.fact237 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic43 _ _ Shared01.fact232 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic43 _ _ Shared01.fact221 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic43 _ _ Shared01.fact220 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic26 _ _ fact5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h73 : Nonempty ℝ := condition7
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact35 : T0Space (sp6) :=
  propLogic26 _ _ Shared01.fact251 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact36 : ¬(T1Space (sp6)) :=
  have _h79 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact38 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic26 _ _ Shared01.fact238 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h89 : Nonempty ℝ := condition7
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact44 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ Shared01.fact248 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h98 : Nonempty ℝ := condition7
  propLogic190 _ _ fact44 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact46 : ¬(CompletelyRegularSpace (sp6)) :=
  have _h102 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact48 : ¬(T2Space (sp6)) :=
  have _h106 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact49 : CompactSpace (sp6) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact50 : PreconnectedSpace (sp6) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact51 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h113 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact52 : ¬(DiscreteTopology (sp6)) :=
  have _h116 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact53 : ¬(Finite (sp6)) :=
  propLogic43 _ _ Shared01.fact236 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic146 _ _ _ Shared03.fact292 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic146 _ _ _ Shared03.fact289 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic146 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic146 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic146 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty ℕ := by
  have h132 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h132
  have h131 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h132
    exact (inferInstance))
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty unitInterval := by
  have h134 : Nonempty unitInterval := inferInstance
  exact h134
private theorem fact61 : TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval) :=
  have _h133 : Nonempty ℕ := condition59
  have _h135 : Nonempty unitInterval := condition60
  propLogic213 _ _ _ _ _ Shared03.fact273 Shared03.fact282 Shared03.fact298 Shared03.fact304 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h138 : Nonempty ℕ := condition59
  have _h139 : Nonempty unitInterval := condition60
  propLogic214 _ _ _ _ _ Shared03.fact281 Shared03.fact311 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact64 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h145 : Nonempty ℕ := condition59
  have _h146 : Nonempty unitInterval := condition60
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact65 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic147 _ _ _ Shared03.fact312 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact67 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic147 _ _ _ Shared03.fact301 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic91 _ _ _ fact64 fact67 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic19 _ _ _ Shared02.fact138 Shared03.fact302 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic147 _ _ _ Shared03.fact307 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h160 : Nonempty ℕ := condition59
  have _h161 : Nonempty unitInterval := condition60
  propLogic215 _ _ _ _ Shared03.fact273 Shared03.fact305 Shared03.fact304 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic147 _ _ _ Shared03.fact310 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact147 Shared03.fact309 Shared03.fact273 Shared03.fact304 Shared03.fact299 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact75 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic197 _ _ _ Shared02.fact150 Shared03.fact104 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact76 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic197 _ _ _ Shared02.fact149 Shared03.fact64 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact77 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic166 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact78 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic197 _ _ _ Shared02.fact141 Shared03.fact63 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact79 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic166 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact80 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic197 _ _ _ Shared03.fact279 Shared03.fact105 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic107 _ _ _ Shared03.fact292 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact82 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic107 _ _ _ Shared03.fact289 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic107 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic107 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic107 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic10 _ _ _ Shared01.fact231 Shared01.fact234 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
private theorem fact87 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h194 : Nonempty ℝ := condition7
  have _h195 : Nonempty ℕ := condition59
  propLogic130 _ _ _ _ _ Shared03.fact273 fact5 Shared03.fact282 fact86 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h198 : Nonempty ℝ := condition7
  have _h199 : Nonempty ℕ := condition59
  propLogic163 _ _ _ _ _ Shared01.fact252 Shared03.fact281 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact90 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h205 : Nonempty ℝ := condition7
  have _h206 : Nonempty ℕ := condition59
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact91 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic101 _ _ _ Shared01.fact253 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic90 _ _ _ fact90 fact91 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact93 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic101 _ _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic91 _ _ _ fact90 fact93 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact95 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic47 _ _ _ Shared01.fact238 Shared02.fact138 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact96 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact245 Shared02.fact143 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact97 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic103 _ _ _ Shared01.fact239 Shared02.fact139 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact98 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact244 Shared02.fact142 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact99 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact100 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic47 _ _ _ fact99 Shared02.fact133 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact102 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact250 Shared02.fact150 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact103 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact249 Shared02.fact149 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact104 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact105 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact243 Shared02.fact141 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact106 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact107 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic102 _ _ _ Shared01.fact251 Shared03.fact279 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic146 _ _ _ Shared01.fact247 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic146 _ _ _ Shared01.fact237 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact110 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic146 _ _ _ Shared01.fact232 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact111 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic146 _ _ _ Shared01.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact112 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic146 _ _ _ Shared01.fact220 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty Unit := by
  have h251 : Nonempty Unit := inferInstance
  exact h251
private theorem fact114 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h250 : Nonempty ℝ := condition7
  have _h252 : Nonempty Unit := condition113
  propLogic213 _ _ _ _ _ Shared01.fact198 fact5 Shared01.fact196 fact86 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h255 : Nonempty ℝ := condition7
  have _h256 : Nonempty Unit := condition113
  propLogic163 _ _ _ _ _ Shared01.fact252 Shared01.fact217 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact117 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h262 : Nonempty ℝ := condition7
  have _h263 : Nonempty Unit := condition113
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact118 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic166 _ _ _ Shared01.fact253 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact119 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ fact117 fact118 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact120 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic166 _ _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact121 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic91 _ _ _ fact117 fact120 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact122 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic19 _ _ _ Shared01.fact238 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact123 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact245 Shared01.fact208 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact124 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h277 : Nonempty ℝ := condition7
  have _h278 : Nonempty Unit := condition113
  propLogic215 _ _ _ _ Shared01.fact198 Shared01.fact205 fact86 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact125 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact244 Shared01.fact212 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact126 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic19 _ _ _ fact99 Shared01.fact199 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact128 : T1Space (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact250 Shared01.fact215 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact129 : T2Space (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact249 Shared01.fact214 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact130 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic166 _ _ _ Shared01.fact223 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact131 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact243 Shared01.fact207 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact132 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic166 _ _ _ Shared01.fact236 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact133 : T0Space (ℝ ⊕ Unit) :=
  propLogic197 _ _ _ Shared01.fact251 Shared01.fact213 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact134 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact135 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic217 _ _ _ _ fact44 fact99 Shared01.fact234 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
private theorem fact136 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ Shared02.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact137 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared02.fact110 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact138 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared02.fact108 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact139 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared02.fact95 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact140 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic99 _ _ _ Shared00.fact245 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact141 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic9 _ _ _ Shared00.fact228 Shared00.fact243 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition142 : Nontrivial TopologyByExample.RealProjectivePlane := by
  have h313 : Nontrivial TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nontrivial
  exact h313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition143 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h315 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h315
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h314 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h316 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic108 _ _ _ _ _ Shared00.fact230 Shared02.fact121 fact141 Shared02.fact96 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h319 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h320 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact230 Shared02.fact121 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h326 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h326
private theorem fact148 : ¬(PreconnectedSpace (sp2)) :=
  have _h327 : Nonempty TopologyByExample.RealProjectivePlane := condition147
  have _h328 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ Shared00.fact247 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact150 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact148 fact149 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact151 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ Shared02.fact109 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact152 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact148 fact151 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact153 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic47 _ _ _ Shared00.fact234 Shared02.fact111 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact154 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact240 Shared02.fact115 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact155 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h342 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h343 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic92 _ _ _ _ Shared00.fact230 Shared02.fact121 Shared00.fact237 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact156 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact239 Shared02.fact117 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic47 _ _ _ Shared00.fact231 Shared02.fact107 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact159 : T1Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact244 Shared02.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact160 : T2Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact243 Shared02.fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact161 : CompactSpace (sp2) :=
  propLogic102 _ _ _ Shared00.fact228 Shared02.fact87 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic110 _ _ _ Shared02.fact114 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact163 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact164 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared00.fact242 Shared02.fact119 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact165 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ _ Shared00.fact227 Shared00.fact245 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact167 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ Shared00.fact245 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ Shared00.fact236 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic10 _ _ _ Shared00.fact233 fact168 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact170 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic218 _ _ _ _ _ Shared00.fact230 Shared00.fact228 Shared00.fact243 Shared00.fact239 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem fact172 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ _ _ Shared00.fact228 Shared00.fact238 fact172 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact175 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h381 : Nonempty TopologyByExample.RealProjectivePlane := condition147
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ Shared00.fact237 fact175 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact177 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h385 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h384 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic13 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 Shared02.fact243 h385
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h387 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h386 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact232 Shared02.fact234 Shared02.fact242 h387
  exact h386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h389 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h388 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact235 Shared02.fact246 h389
  exact h388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h391 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h390 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact232 Shared02.fact234 Shared02.fact242 h391
  exact h390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h393 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h392 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic78 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact238 Shared02.fact232 Shared02.fact241 h393
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h396 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h395 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic22 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact255 Shared02.fact246 h396
  exact h395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h397 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h394 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact234 fact183 h397
  exact h394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h399 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h398 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact183 h399
  exact h398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h401 : (((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h400 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic41 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact256 h401
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h403 : (((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h402 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic41 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact253 h403
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h405 : (((TopologyByExample.CountableHomeomorphismGroup (sp3)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h404 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic41 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact240 h405
  exact h404
private theorem fact189 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h407 : (((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h406 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic41 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact258 h407
  exact h406
private theorem fact191 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : TopologyByExample.HomogeneousSpace (sp3) := by
  have h409 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp3))
  have h408 : TopologyByExample.HomogeneousSpace (sp3) := propLogic1 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact236 h409
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h411 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h410 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact189 fact190 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h413 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h412 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact193 h413
  exact h412
private theorem fact195 : TopologyByExample.UniquelyHomogeneousSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h415 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp3))
  have h414 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact254 h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.OpenOrbitsSpace (sp3) := by
  have h417 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h416 : TopologyByExample.OpenOrbitsSpace (sp3) := propLogic1 (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact237 h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := by
  have h419 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h418 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) := propLogic41 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) fact180 h419
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : T1Space (sp3) := by
  have h423 : (((T1Space (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp3))))
  have h422 : T1Space (sp3) := propLogic42 (T1Space (sp3)) h423
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : T0Space (sp3) := by
  have h424 : (T1Space (sp3)) → (T0Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp3))
  have h421 : T0Space (sp3) := propLogic1 (T0Space (sp3)) (T1Space (sp3)) fact199 h424
  exact h421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(DiscreteTopology (sp3)) := by
  have h426 : (DiscreteTopology (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp3))
  have h425 : ¬(DiscreteTopology (sp3)) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (DiscreteTopology (sp3)) fact191 h426
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h427 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h420 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact189 fact200 fact201 h427
  exact h420
private theorem fact203 : TopologicalSpace.SeparableSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h429 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h3
    exact («conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h428 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic20 (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact203 fact195 fact201 h429
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h431 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp3))
  have h430 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic40 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact195 fact191 h431
  exact h430
private theorem fact206 : PreirreducibleSpace (sp3) := TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(Subsingleton (sp3)) := by
  have h434 : ((Subsingleton (sp3)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp3)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X))
  have h433 : ¬(Subsingleton (sp3)) := propLogic43 (Subsingleton (sp3)) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact246 h434
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(T2Space (sp3)) := by
  have h435 : (PreirreducibleSpace (sp3)) → (T2Space (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : PreirreducibleSpace (sp3) := h1
    let : T2Space (sp3) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h432 : ¬(T2Space (sp3)) := propLogic22 (PreirreducibleSpace (sp3)) (Subsingleton (sp3)) (T2Space (sp3)) fact206 fact207 h435
  exact h432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(CompactSpace (sp3)) := by
  have h437 : ((CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h436 : ¬(CompactSpace (sp3)) := propLogic43 (CompactSpace (sp3)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact244 h437
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : TopologyByExample.StronglyConnectedSpace (sp3) := by
  have h440 : (PreirreducibleSpace (sp3)) → (TopologyByExample.StronglyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp3))
  have h439 : TopologyByExample.StronglyConnectedSpace (sp3) := propLogic0 (PreirreducibleSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact206 h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : PreconnectedSpace (sp3) := by
  have h441 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (PreconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp3))
  have h438 : PreconnectedSpace (sp3) := propLogic1 (PreconnectedSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) fact210 h441
  exact h438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(SecondCountableTopology (sp3)) := by
  have h444 : (((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-second-countable» (X := X) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h443 : ¬(SecondCountableTopology (sp3)) := propLogic41 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact257 h444
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h445 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h442 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic3 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact203 fact212 h445
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(Finite (sp3)) := by
  have h447 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h446 : ¬(Finite (sp3)) := propLogic43 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared02.fact252 h447
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h449 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp3))))
  have h448 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic93 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp3)) Shared03.fact122 h449
  exact h448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h451 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3))))
  have h450 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) fact187 h451
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h453 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h452 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp3)) fact188 h453
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) := by
  have h456 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    let : TopologyByExample.HasIsolatedPoint (sp3) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h455 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) := propLogic10 (DiscreteTopology (sp3)) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomogeneousSpace (sp3)) fact192 fact201 h456
  exact h455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty Bool := by
  have h458 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h458
  have h457 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h458
    exact (inferInstance))
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty (sp3) := by
  have h460 : Nonempty (sp3) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h459 : Nonempty Bool := condition219
  have h461 : Nonempty (sp3) := condition220
  have h462 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0)))) := by
    clear * - h459 h461
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h459
    let : Nonempty (sp3) := h461
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0))))
  have h454 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic118 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp3)) Shared03.fact1 Shared03.fact114 fact189 fact218 h462
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h464 : (((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3))))
  have h463 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic81 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact190 h464
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h466 : (((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp3))))
  have h465 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic81 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp3)) fact191 h466
  exact h465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : LocallyConnectedSpace (sp3) := by
  have h470 : (PreirreducibleSpace (sp3)) → (LocallyConnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : PreirreducibleSpace (sp3) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp3))
  have h469 : LocallyConnectedSpace (sp3) := propLogic0 (PreirreducibleSpace (sp3)) (LocallyConnectedSpace (sp3)) fact206 h470
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TotallyDisconnectedSpace (sp3)) := by
  have h471 : (LocallyConnectedSpace (sp3)) → (TotallyDisconnectedSpace (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : LocallyConnectedSpace (sp3) := h1
    let : TotallyDisconnectedSpace (sp3) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h468 : ¬(TotallyDisconnectedSpace (sp3)) := propLogic46 (DiscreteTopology (sp3)) (LocallyConnectedSpace (sp3)) (TotallyDisconnectedSpace (sp3)) fact224 fact201 h471
  exact h468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h472 : Nonempty Bool := condition219
  have h473 : Nonempty (sp3) := condition220
  have h474 : (((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool))) := by
    clear * - h472 h473
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h472
    let : Nonempty (sp3) := h473
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool)))
  have h467 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic219 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp3)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp3)) Shared03.fact49 fact225 h474
  exact h467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h476 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h475 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact226 h476
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(PreconnectedSpace (sp0)) := by
  have h479 : Nonempty Bool := condition219
  have h480 : Nonempty (sp3) := condition220
  have h481 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h479 h480
    let X : Type _ := Bool
    let Y : Type _ := sp3
    let : Nonempty Bool := h479
    let : Nonempty (sp3) := h480
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h478 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h481
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(TotallySeparatedSpace (sp3)) := by
  have h484 : (TotallySeparatedSpace (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TotallySeparatedSpace (sp3) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp3))
  have h483 : ¬(TotallySeparatedSpace (sp3)) := propLogic4 (T2Space (sp3)) (TotallySeparatedSpace (sp3)) fact208 h484
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TotallySeparatedSpace (sp0)) := by
  have h485 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp3)))
  have h482 : ¬(TotallySeparatedSpace (sp0)) := propLogic83 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp3)) fact229 h485
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h486 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h477 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact228 fact230 h486
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(DiscreteTopology (sp0)) := by
  have h489 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp3)))
  have h488 : ¬(DiscreteTopology (sp0)) := propLogic83 (DiscreteTopology (sp0)) (DiscreteTopology Bool) (DiscreteTopology (sp3)) fact201 h489
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h490 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h487 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic91 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact228 fact232 h490
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h492 : (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h491 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) Shared03.fact119 fact196 h492
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h494 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp3)))
  have h493 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic85 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp3)) Shared03.fact121 fact197 h494
  exact h493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h496 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h495 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic97 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) Shared03.fact28 fact198 h496
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h498 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)))
  have h497 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic83 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) fact202 h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h500 : (((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool)))
  have h499 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic220 (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace Bool) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (DiscreteTopology Bool) (DiscreteTopology (sp3)) (TopologyByExample.HasIsolatedPoint Bool) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp3)) (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (sp3)) Shared03.fact43 fact203 Shared03.fact1 fact218 fact204 h500
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp3)) := by
  have h505 : (TopologyByExample.StronglyConnectedSpace (sp3)) → (TopologyByExample.FunctionallyHausdorffSpace (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp3) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp3) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h504 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp3)) := propLogic13 (TopologyByExample.FunctionallyHausdorffSpace (sp3)) (TopologyByExample.StronglyConnectedSpace (sp3)) (Subsingleton (sp3)) fact210 fact207 h505
  exact h504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(CompletelyRegularSpace (sp3)) := by
  have h506 : (CompletelyRegularSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.FunctionallyHausdorffSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : CompletelyRegularSpace (sp3) := h1
    let : T0Space (sp3) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp3))
  have h503 : ¬(CompletelyRegularSpace (sp3)) := propLogic3 (CompletelyRegularSpace (sp3)) (TopologyByExample.FunctionallyHausdorffSpace (sp3)) (T0Space (sp3)) fact200 fact239 h506
  exact h503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(CompletelyRegularSpace (sp0)) := by
  have h507 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp3)))
  have h502 : ¬(CompletelyRegularSpace (sp0)) := propLogic83 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp3)) fact240 h507
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h508 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h501 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact241 h508
  exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : T1Space (sp0) := by
  have h510 : ((T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp3)))
  have h509 : T1Space (sp0) := propLogic85 (T1Space (sp0)) (T1Space Bool) (T1Space (sp3)) Shared03.fact46 fact199 h510
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(T2Space (sp0)) := by
  have h512 : ((T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp3)))
  have h511 : ¬(T2Space (sp0)) := propLogic83 (T2Space (sp0)) (T2Space Bool) (T2Space (sp3)) fact208 h512
  exact h511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(CompactSpace (sp0)) := by
  have h514 : ((CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp3)))
  have h513 : ¬(CompactSpace (sp0)) := propLogic83 (CompactSpace (sp0)) (CompactSpace Bool) (CompactSpace (sp3)) fact209 h514
  exact h513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h516 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp3)))
  have h515 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic83 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp3)) fact213 h516
  exact h515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(Finite (sp0)) := by
  have h518 : ((Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp3)))
  have h517 : ¬(Finite (sp0)) := propLogic83 (Finite (sp0)) (Finite Bool) (Finite (sp3)) fact214 h518
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : T0Space (sp0) := by
  have h520 : ((T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp3)))
  have h519 : T0Space (sp0) := propLogic85 (T0Space (sp0)) (T0Space Bool) (T0Space (sp3)) Shared03.fact3 fact200 h520
  exact h519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h522 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp3))))
  have h521 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic107 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Unit) fact186 h522
  exact h521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h524 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp3))))
  have h523 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic107 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact187 h524
  exact h523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h526 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp3))))
  have h525 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic107 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact188 h526
  exact h525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h528 : Nonempty Unit := condition113
  have h529 : Nonempty (sp3) := condition220
  have h530 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1)))) := by
    clear * - h528 h529
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h528
    let : Nonempty (sp3) := h529
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1))))
  have h527 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic130 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) Shared01.fact198 Shared01.fact192 fact189 fact218 h530
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h532 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3))))
  have h531 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic107 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact190 h532
  exact h531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h534 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp3)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp3))))
  have h533 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic107 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact191 h534
  exact h533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h536 : Nonempty Unit := condition113
  have h537 : Nonempty (sp3) := condition220
  have h538 : (((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit))) := by
    clear * - h536 h537
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h536
    let : Nonempty (sp3) := h537
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp3))) ∧ ((LocallyCompactSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp3))) ∧ ((TotallyDisconnectedSpace (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit)))
  have h535 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic214 (TopologyByExample.HomogeneousSpace (sp1)) (LocallyCompactSpace (sp3)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp3)) (TotallyDisconnectedSpace Unit) Shared01.fact217 fact225 h538
  exact h535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h540 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h539 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact255 h540
  exact h539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(PreconnectedSpace (sp1)) := by
  have h543 : Nonempty Unit := condition113
  have h544 : Nonempty (sp3) := condition220
  have h545 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h543 h544
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h543
    let : Nonempty (sp3) := h544
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h542 : ¬(PreconnectedSpace (sp1)) := propLogic88 (PreconnectedSpace (sp1)) h545
  exact h542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TotallySeparatedSpace (sp1)) := by
  have h547 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace Unit) ∧ (TotallySeparatedSpace (sp3)))
  have h546 : ¬(TotallySeparatedSpace (sp1)) := propLogic110 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (sp3)) (TotallySeparatedSpace Unit) fact229 h547
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h548 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h541 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic90 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact257 fact258 h548
  exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(DiscreteTopology (sp1)) := by
  have h551 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (sp3)))
  have h550 : ¬(DiscreteTopology (sp1)) := propLogic110 (DiscreteTopology (sp1)) (DiscreteTopology (sp3)) (DiscreteTopology Unit) fact201 h551
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h552 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h549 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic91 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact257 fact260 h552
  exact h549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h554 : (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h553 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic47 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) Shared01.fact204 fact196 h554
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h556 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (sp3)))
  have h555 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic102 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp3)) (TopologyByExample.OpenOrbitsSpace Unit) Shared01.fact208 fact197 h556
  exact h555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h558 : Nonempty Unit := condition113
  have h559 : Nonempty (sp3) := condition220
  have h560 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * - h558 h559
    let X : Type _ := Unit
    let Y : Type _ := sp3
    let : Nonempty Unit := h558
    let : Nonempty (sp3) := h559
    exact («conditional_rule.sum-dn-hfpp-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h557 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic106 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact198 Shared01.fact205 fact218 h560
  exact h557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h562 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)))
  have h561 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic110 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact202 h562
  exact h561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h564 : (((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (sp3)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp3))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (sp3)) → (TopologyByExample.HasIsolatedPoint (sp3)) ∨ (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology (sp3))) ∧ ((TopologyByExample.HasIsolatedPoint (sp3)) → (TopologyByExample.HomogeneousSpace (sp1)) → (DiscreteTopology Unit)))
  have h563 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic221 (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) (DiscreteTopology (sp3)) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp3)) (TopologyByExample.HasIsolatedPoint Unit) (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace Unit) (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace Unit) Shared01.fact211 fact203 Shared01.fact198 fact218 fact204 h564
  exact h563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(CompletelyRegularSpace (sp1)) := by
  have h567 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (sp3)))
  have h566 : ¬(CompletelyRegularSpace (sp1)) := propLogic110 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (sp3)) (CompletelyRegularSpace Unit) fact240 h567
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h568 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h565 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact267 h568
  exact h565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : T1Space (sp1) := by
  have h570 : ((T1Space (sp1)) ↔ (T1Space Unit) ∧ (T1Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space Unit) ∧ (T1Space (sp3)))
  have h569 : T1Space (sp1) := propLogic102 (T1Space (sp1)) (T1Space (sp3)) (T1Space Unit) Shared01.fact215 fact199 h570
  exact h569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(T2Space (sp1)) := by
  have h572 : ((T2Space (sp1)) ↔ (T2Space Unit) ∧ (T2Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space Unit) ∧ (T2Space (sp3)))
  have h571 : ¬(T2Space (sp1)) := propLogic110 (T2Space (sp1)) (T2Space (sp3)) (T2Space Unit) fact208 h572
  exact h571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(CompactSpace (sp1)) := by
  have h574 : ((CompactSpace (sp1)) ↔ (CompactSpace Unit) ∧ (CompactSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace Unit) ∧ (CompactSpace (sp3)))
  have h573 : ¬(CompactSpace (sp1)) := propLogic110 (CompactSpace (sp1)) (CompactSpace (sp3)) (CompactSpace Unit) fact209 h574
  exact h573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h576 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (sp3)))
  have h575 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic110 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp3)) (TopologicalSpace.MetrizableSpace Unit) fact213 h576
  exact h575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(Finite (sp1)) := by
  have h578 : ((Finite (sp1)) ↔ (Finite Unit) ∧ (Finite (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite Unit) ∧ (Finite (sp3)))
  have h577 : ¬(Finite (sp1)) := propLogic110 (Finite (sp1)) (Finite (sp3)) (Finite Unit) fact214 h578
  exact h577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : T0Space (sp1) := by
  have h580 : ((T0Space (sp1)) ↔ (T0Space Unit) ∧ (T0Space (sp3))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := sp3
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space Unit) ∧ (T0Space (sp3)))
  have h579 : T0Space (sp1) := propLogic102 (T0Space (sp1)) (T0Space (sp3)) (T0Space Unit) Shared01.fact213 fact200 h580
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h582 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty (ℕ → ℝ) := by
  have h584 : Nonempty (ℕ → ℝ) := inferInstance
  exact h584
private theorem fact277 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h583 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h585 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact203 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact278 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h588 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h589 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact196 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact279 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h592 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h593 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact192 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact280 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h596 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h597 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact182 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact281 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h600 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h601 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact181 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact282 : T2Space (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact249 («conditional_rule.countable-power-t2» (X := (ℝ)))
private theorem fact283 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
private theorem fact284 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h606 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  propLogic168 _ _ _ _ Shared00.fact205 fact282 fact283 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact285 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic1 _ _ Shared01.fact231 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact286 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact191 fact285 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact287 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact288 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
private theorem fact289 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact180 fact288 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact290 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h618 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h619 : Nonempty (ℕ → ℝ) := condition276
  propLogic89 _ _ _ Shared00.fact201 («conditional_rule.product-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact291 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h622 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h623 : Nonempty (ℕ → ℝ) := condition276
  propLogic89 _ _ _ Shared00.fact208 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact292 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact290 fact291 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (sp4)) (h2 := h2))
private theorem fact293 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h627 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h628 : Nonempty (ℕ → ℝ) := condition276
  propLogic210 _ _ _ _ _ Shared00.fact191 Shared00.fact209 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact294 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℝ) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℝ)))
private theorem fact295 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact197 fact294 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact296 : TopologyByExample.OpenOrbitsSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → ℝ)))
private theorem fact297 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact200 fact296 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact298 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h639 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h640 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ Shared00.fact199 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact299 : T1Space (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact250 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact300 : T1Space (sp4) :=
  propLogic14 _ _ _ Shared00.fact206 fact299 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact301 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact226 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact302 : PreconnectedSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact188 fact301 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact303 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic152 _ _ _ _ _ fact300 fact302 fact291 fact290 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (sp4)) (h4 := h4))
private theorem fact304 : T2Space (sp4) :=
  propLogic14 _ _ _ Shared00.fact205 fact282 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact305 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact248 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact306 : SecondCountableTopology (sp4) :=
  propLogic14 _ _ _ Shared00.fact204 fact305 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact307 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ Shared01.fact218 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
private theorem fact308 : RegularSpace ℝ :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
private theorem fact309 : RegularSpace (ℕ → ℝ) :=
  propLogic26 _ _ fact308 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact310 : RegularSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact202 fact309 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact311 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact224 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact312 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact187 fact311 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact313 : BaireSpace (sp4) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact314 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ Shared00.fact208 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact315 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h676 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h677 : Nonempty (ℕ → ℝ) := condition276
  propLogic93 _ _ _ fact314 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact316 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h680 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h681 : Nonempty (ℕ → ℝ) := condition276
  propLogic89 _ _ _ Shared00.fact193 («conditional_rule.product-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic122 _ _ _ _ _ _ _ _ fact304 fact306 fact286 fact310 fact313 fact315 fact316 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp4)) (h7 := h7))
private theorem fact318 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic14 _ _ _ Shared00.fact179 fact287 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact319 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic43 _ _ Shared01.fact223 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact320 : ¬(CompactSpace (sp4)) :=
  have _h689 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h690 : Nonempty (ℕ → ℝ) := condition276
  propLogic83 _ _ _ fact319 («conditional_rule.product-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact321 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact243 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact322 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact185 fact321 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact323 : ¬(DiscreteTopology (sp4)) :=
  have _h697 : Nonempty (ℕ → ℝ) := condition276
  propLogic41 _ _ Shared00.fact194 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact324 : ¬(Finite (sp4)) :=
  have _h700 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition275
  have _h701 : Nonempty (ℕ → ℝ) := condition276
  propLogic89 _ _ _ Shared00.fact195 («conditional_rule.product-finite» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact325 : T0Space (ℕ → ℝ) :=
  propLogic26 _ _ Shared01.fact251 («conditional_rule.countable-power-t0» (X := (ℝ)))
private theorem fact326 : T0Space (sp4) :=
  propLogic14 _ _ _ Shared00.fact207 fact325 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact6, fact8, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact20, fact10, fact19, fact21, fact23, fact24, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact6) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact10) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_false fact24) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact9, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact45, fact47, fact36, fact48, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact33) (dec_false fact34) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact36) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact35, realises12⟩
-- 00000100001010001100100: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (T1Space (ℕ ⊕ unitInterval)) ∧ (T2Space (ℕ ⊕ unitInterval)) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval)) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(Finite (ℕ ⊕ unitInterval))) := ⟨fact54, fact55, fact56, fact57, fact58, fact61, fact62, fact63, fact66, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact64, fact78, fact67, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  Core.mk_realises 1250336 (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_false fact77) (dec_false fact64) (dec_true fact78) (dec_false fact67) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250336 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, fact80, realises13⟩
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact81, fact82, fact83, fact84, fact85, fact87, fact88, fact89, fact92, fact94, fact95, fact96, fact97, fact98, fact100, fact101, fact102, fact103, fact104, fact90, fact105, fact93, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_true fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact90) (dec_true fact105) (dec_false fact93) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact107, realises17⟩
-- 00000100001111101100100: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (T1Space (ℝ ⊕ Unit)) ∧ (T2Space (ℝ ⊕ Unit)) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit)) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(Finite (ℝ ⊕ Unit))) := ⟨fact108, fact109, fact110, fact111, fact112, fact114, fact115, fact116, fact119, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact117, fact131, fact120, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  Core.mk_realises 1276960 (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false fact121) (dec_true fact122) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_true fact128) (dec_true fact129) (dec_false fact130) (dec_false fact117) (dec_true fact131) (dec_false fact120) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276960 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, fact133, realises19⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared01.fact247, Shared01.fact237, Shared01.fact232, Shared01.fact221, Shared01.fact220, fact5, Shared01.fact231, Shared01.fact219, fact134, fact135, Shared01.fact238, Shared01.fact245, Shared01.fact239, Shared01.fact244, fact99, Shared01.fact218, Shared01.fact250, Shared01.fact249, Shared01.fact223, Shared01.fact226, Shared01.fact243, Shared01.fact234, Shared01.fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared01.fact247) (dec_false Shared01.fact237) (dec_false Shared01.fact232) (dec_false Shared01.fact221) (dec_false Shared01.fact220) (dec_true fact5) (dec_true Shared01.fact231) (dec_true Shared01.fact219) (dec_true fact134) (dec_false fact135) (dec_true Shared01.fact238) (dec_true Shared01.fact245) (dec_false Shared01.fact239) (dec_true Shared01.fact244) (dec_true fact99) (dec_true Shared01.fact218) (dec_true Shared01.fact250) (dec_true Shared01.fact249) (dec_false Shared01.fact223) (dec_true Shared01.fact226) (dec_true Shared01.fact243) (dec_false Shared01.fact234) (dec_false Shared01.fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared01.fact251, realises27⟩
-- 00000100001111101110000: sum(real-projective-plane, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact136, fact137, fact138, fact139, fact140, fact144, fact145, fact146, fact150, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact148, fact162, fact151, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (490528 : Nat).testBit i.val) :=
  Core.mk_realises 490528 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact150) (dec_false fact152) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_true fact161) (dec_false fact148) (dec_false fact162) (dec_false fact151) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (490528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact164, realises73⟩
-- 00000111101111101111100: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (T1Space TopologyByExample.RealProjectivePlane) ∧ (T2Space TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(Finite TopologyByExample.RealProjectivePlane)) := ⟨fact166, fact167, fact169, fact165, Shared00.fact245, fact141, Shared00.fact233, Shared00.fact227, fact170, fact173, Shared00.fact234, Shared00.fact240, Shared00.fact237, Shared00.fact239, Shared00.fact231, fact176, Shared00.fact244, Shared00.fact243, Shared00.fact228, Shared00.fact230, Shared00.fact238, fact172, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  Core.mk_realises 2063840 (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_false fact165) (dec_false Shared00.fact245) (dec_true fact141) (dec_true Shared00.fact233) (dec_true Shared00.fact227) (dec_true fact170) (dec_false fact173) (dec_true Shared00.fact234) (dec_true Shared00.fact240) (dec_true Shared00.fact237) (dec_true Shared00.fact239) (dec_true Shared00.fact231) (dec_false fact176) (dec_true Shared00.fact244) (dec_true Shared00.fact243) (dec_true Shared00.fact228) (dec_true Shared00.fact230) (dec_true Shared00.fact238) (dec_false fact172) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, Shared00.fact242, realises74⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared02.fact256, Shared02.fact253, Shared02.fact240, Shared02.fact232, Shared02.fact258, Shared02.fact249, Shared02.fact236, fact178, fact179, Shared02.fact235, Shared02.fact254, Shared02.fact237, fact180, fact181, fact182, fact184, Shared02.fact243, fact183, Shared02.fact244, Shared02.fact251, fact185, Shared02.fact242, Shared02.fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared02.fact256) (dec_false Shared02.fact253) (dec_false Shared02.fact240) (dec_true Shared02.fact232) (dec_false Shared02.fact258) (dec_false Shared02.fact249) (dec_true Shared02.fact236) (dec_false fact178) (dec_false fact179) (dec_true Shared02.fact235) (dec_true Shared02.fact254) (dec_true Shared02.fact237) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_false Shared02.fact243) (dec_false fact183) (dec_false Shared02.fact244) (dec_true Shared02.fact251) (dec_false fact185) (dec_false Shared02.fact242) (dec_false Shared02.fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared02.fact234, realises76⟩
-- 00010010011100001001000: refined-real-layers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := ⟨fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact202, fact204, fact205, fact199, fact208, fact209, fact211, fact213, fact201, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (593480 : Nat).testBit i.val) :=
  Core.mk_realises 593480 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_true fact199) (dec_false fact208) (dec_false fact209) (dec_true fact211) (dec_false fact213) (dec_false fact201) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, fact200, realises77⟩
-- 00010000001100001000000: sum(finite-discrete, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact215, fact216, fact217, fact221, fact222, fact223, fact226, fact227, fact231, fact233, fact234, fact235, fact236, fact237, fact238, fact242, fact243, fact244, fact245, fact228, fact246, fact232, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (68616 : Nat).testBit i.val) :=
  Core.mk_realises 68616 (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact226) (dec_false fact227) (dec_false fact231) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact228) (dec_false fact246) (dec_false fact232) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68616 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact248, realises164⟩
-- 00010000001110001000000: sum(one-point-space, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact259, fact261, fact262, fact263, fact264, fact265, fact266, fact268, fact269, fact270, fact271, fact257, fact272, fact260, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (72712 : Nat).testBit i.val) :=
  Core.mk_realises 72712 (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact259) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact257) (dec_false fact272) (dec_false fact260) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72712 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact274, realises165⟩
-- 00000011001100011101100: product(dyadic-solenoid, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T1Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T2Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (PreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(Finite ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) := ⟨fact277, fact278, fact279, fact280, fact281, fact284, fact286, fact289, fact292, fact293, fact295, fact297, fact298, fact303, fact317, fact318, fact300, fact304, fact320, fact302, fact322, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  Core.mk_realises 1805504 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact284) (dec_true fact286) (dec_true fact289) (dec_false fact292) (dec_false fact293) (dec_true fact295) (dec_true fact297) (dec_false fact298) (dec_false fact303) (dec_false fact317) (dec_true fact318) (dec_true fact300) (dec_true fact304) (dec_false fact320) (dec_true fact302) (dec_true fact322) (dec_false fact323) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), inferInstance, fact326, realises186⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
