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
private noncomputable abbrev sp1 := (TopologyByExample.RealProjectivePlane) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp2 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev sp4 := (TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (ℝ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic53 _ _ Shared01.fact160 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic53 _ _ Shared01.fact150 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic53 _ _ Shared01.fact145 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic53 _ _ Shared01.fact134 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic53 _ _ Shared01.fact133 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic27 _ _ fact5 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h15 : Nonempty ℝ := condition7
  propLogic158 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact9 : T0Space (sp5) :=
  propLogic27 _ _ Shared01.fact164 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact10 : ¬(T1Space (sp5)) :=
  have _h21 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic5 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic27 _ _ Shared01.fact151 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  have _h31 : Nonempty ℝ := condition7
  propLogic159 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  propLogic54 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact18 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h38 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact19 : ¬(T2Space (sp5)) :=
  have _h42 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic5 _ _ _ fact9 fact19 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp5)))
private theorem fact21 : ¬(CompactSpace (sp5)) :=
  propLogic53 _ _ Shared01.fact136 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact22 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic54 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact23 : PreconnectedSpace (sp5) :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact24 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic9 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp5)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h55 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact26 : ¬(DiscreteTopology (sp5)) :=
  propLogic9 _ _ fact25 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp5)))
private theorem fact27 : ¬(Finite (sp5)) :=
  propLogic53 _ _ Shared01.fact149 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic53 _ _ Shared01.fact160 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic53 _ _ Shared01.fact150 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic53 _ _ Shared01.fact145 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic53 _ _ Shared01.fact134 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic53 _ _ Shared01.fact133 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic27 _ _ fact5 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h73 : Nonempty ℝ := condition7
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact35 : T0Space (sp6) :=
  propLogic27 _ _ Shared01.fact164 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact36 : ¬(T1Space (sp6)) :=
  have _h79 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact38 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic27 _ _ Shared01.fact151 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h89 : Nonempty ℝ := condition7
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact44 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ Shared01.fact161 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h98 : Nonempty ℝ := condition7
  propLogic193 _ _ fact44 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact46 : ¬(CompletelyRegularSpace (sp6)) :=
  have _h102 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact46 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact48 : ¬(T2Space (sp6)) :=
  have _h106 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact49 : CompactSpace (sp6) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact50 : PreconnectedSpace (sp6) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact51 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h113 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact52 : ¬(DiscreteTopology (sp6)) :=
  have _h116 : Nonempty ℝ := condition7
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact53 : ¬(Finite (sp6)) :=
  propLogic53 _ _ Shared01.fact149 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic149 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic149 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic149 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic149 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ ⊕ unitInterval)) :=
  propLogic149 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (unitInterval)))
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
  propLogic214 _ _ _ _ _ Shared03.fact22 Shared03.fact28 Shared02.fact330 Shared02.fact335 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h138 : Nonempty ℕ := condition59
  have _h139 : Nonempty unitInterval := condition60
  propLogic215 _ _ _ _ _ Shared03.fact54 Shared02.fact342 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic9 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact64 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h145 : Nonempty ℕ := condition59
  have _h146 : Nonempty unitInterval := condition60
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact65 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic150 _ _ _ Shared02.fact343 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic90 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact67 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic150 _ _ _ Shared02.fact332 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic92 _ _ _ fact64 fact67 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ ⊕ unitInterval)) (h2 := h2))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ ⊕ unitInterval) :=
  propLogic23 _ _ _ Shared03.fact38 Shared02.fact333 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ ⊕ unitInterval)) :=
  propLogic150 _ _ _ Shared02.fact338 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact71 : TopologyByExample.HomeomorphismFixedPointProperty (ℕ ⊕ unitInterval) :=
  have _h160 : Nonempty ℕ := condition59
  have _h161 : Nonempty unitInterval := condition60
  propLogic216 _ _ _ _ Shared03.fact22 Shared02.fact336 Shared02.fact335 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic150 _ _ _ Shared02.fact341 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact47 Shared02.fact340 Shared03.fact22 Shared02.fact335 Shared02.fact331 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic9 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact75 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic200 _ _ _ Shared03.fact50 Shared02.fact204 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact76 : T2Space (ℕ ⊕ unitInterval) :=
  propLogic200 _ _ _ Shared03.fact49 Shared02.fact203 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact77 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic170 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact78 : TopologicalSpace.MetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic200 _ _ _ Shared03.fact41 Shared02.fact202 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact79 : ¬(Finite (ℕ ⊕ unitInterval)) :=
  propLogic170 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact80 : T0Space (ℕ ⊕ unitInterval) :=
  propLogic200 _ _ _ Shared03.fact48 Shared02.fact205 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact82 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic110 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic15 _ _ _ Shared01.fact144 Shared01.fact147 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
private theorem fact87 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h194 : Nonempty ℝ := condition7
  have _h195 : Nonempty ℕ := condition59
  propLogic134 _ _ _ _ _ Shared03.fact22 fact5 Shared03.fact28 fact86 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h198 : Nonempty ℝ := condition7
  have _h199 : Nonempty ℕ := condition59
  propLogic167 _ _ _ _ _ Shared01.fact165 Shared03.fact54 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact89 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic9 _ _ fact88 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact90 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h205 : Nonempty ℝ := condition7
  have _h206 : Nonempty ℕ := condition59
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact91 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic104 _ _ _ Shared01.fact166 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic90 _ _ _ fact90 fact91 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact93 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic104 _ _ _ Shared01.fact147 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic92 _ _ _ fact90 fact93 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact95 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic80 _ _ _ Shared01.fact151 Shared03.fact38 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact96 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact158 Shared03.fact43 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact97 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic106 _ _ _ Shared01.fact152 Shared03.fact39 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact98 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact157 Shared03.fact42 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact99 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact100 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic80 _ _ _ fact99 Shared03.fact33 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic9 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact102 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact163 Shared03.fact50 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact103 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact162 Shared03.fact49 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact104 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic113 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact105 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact156 Shared03.fact41 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact106 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic113 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact107 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic105 _ _ _ Shared01.fact164 Shared03.fact48 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic149 _ _ _ Shared01.fact160 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic149 _ _ _ Shared01.fact150 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact110 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic149 _ _ _ Shared01.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact111 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic149 _ _ _ Shared01.fact134 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
private theorem fact112 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ Unit)) :=
  propLogic149 _ _ _ Shared01.fact133 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty Unit := by
  have h251 : Nonempty Unit := inferInstance
  exact h251
private theorem fact114 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ Unit) :=
  have _h250 : Nonempty ℝ := condition7
  have _h252 : Nonempty Unit := condition113
  propLogic214 _ _ _ _ _ Shared03.fact199 fact5 Shared03.fact197 fact86 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (Unit)))
private theorem fact115 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h255 : Nonempty ℝ := condition7
  have _h256 : Nonempty Unit := condition113
  propLogic167 _ _ _ _ _ Shared01.fact165 Shared03.fact218 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact116 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic9 _ _ fact115 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact117 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h262 : Nonempty ℝ := condition7
  have _h263 : Nonempty Unit := condition113
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact118 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic170 _ _ _ Shared01.fact166 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact119 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic90 _ _ _ fact117 fact118 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact120 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic170 _ _ _ Shared01.fact147 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact121 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic92 _ _ _ fact117 fact120 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ Unit)) (h2 := h2))
private theorem fact122 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic23 _ _ _ Shared01.fact151 Shared03.fact205 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact123 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact158 Shared03.fact209 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (Unit)))
private theorem fact124 : TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ Unit) :=
  have _h277 : Nonempty ℝ := condition7
  have _h278 : Nonempty Unit := condition113
  propLogic216 _ _ _ _ Shared03.fact199 Shared03.fact206 fact86 («conditional_rule.sum-nd-hfpp-right» (X := (ℝ)) (Y := (Unit)))
private theorem fact125 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact157 Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact126 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic23 _ _ _ fact99 Shared03.fact200 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic9 _ _ fact116 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact128 : T1Space (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact163 Shared03.fact216 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact129 : T2Space (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact162 Shared03.fact215 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (Unit)))
private theorem fact130 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic170 _ _ _ Shared01.fact136 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact131 : TopologicalSpace.MetrizableSpace (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact156 Shared03.fact208 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact132 : ¬(Finite (ℝ ⊕ Unit)) :=
  propLogic170 _ _ _ Shared01.fact149 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (Unit)))
private theorem fact133 : T0Space (ℝ ⊕ Unit) :=
  propLogic200 _ _ _ Shared01.fact164 Shared03.fact214 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (Unit)))
private theorem fact134 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact135 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic218 _ _ _ _ fact44 fact99 Shared01.fact147 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
private theorem fact136 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic110 _ _ _ Shared02.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact137 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared02.fact145 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact138 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared02.fact143 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact139 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared02.fact130 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact140 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic102 _ _ _ Shared02.fact325 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact141 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic14 _ _ _ Shared02.fact308 Shared02.fact323 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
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
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h314 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h316 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic111 _ _ _ _ _ Shared02.fact310 Shared02.fact156 fact141 Shared02.fact131 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h319 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h320 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact310 Shared02.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h326 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h326
private theorem fact148 : ¬(PreconnectedSpace (sp1)) :=
  have _h327 : Nonempty TopologyByExample.RealProjectivePlane := condition147
  have _h328 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic104 _ _ _ Shared02.fact327 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact150 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact148 fact149 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact151 : ¬(DiscreteTopology (sp1)) :=
  propLogic113 _ _ _ Shared02.fact144 («conditional_rule.sum-discrete» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact152 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact148 fact151 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact153 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact314 Shared02.fact146 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact154 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic105 _ _ _ Shared02.fact320 Shared02.fact150 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact155 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h342 : Nontrivial TopologyByExample.RealProjectivePlane := condition142
  have _h343 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition143
  propLogic94 _ _ _ _ Shared02.fact310 Shared02.fact156 Shared02.fact317 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact156 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic105 _ _ _ Shared02.fact319 Shared02.fact152 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact311 Shared02.fact142 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact159 : T1Space (sp1) :=
  propLogic105 _ _ _ Shared02.fact324 Shared02.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact160 : T2Space (sp1) :=
  propLogic105 _ _ _ Shared02.fact323 Shared02.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact161 : CompactSpace (sp1) :=
  propLogic105 _ _ _ Shared02.fact308 Shared02.fact122 («conditional_rule.sum-compact» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic113 _ _ _ Shared02.fact149 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact163 : ¬(Finite (sp1)) :=
  propLogic113 _ _ _ Shared02.fact129 («conditional_rule.sum-finite» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact164 : T0Space (sp1) :=
  propLogic105 _ _ _ Shared02.fact322 Shared02.fact154 («conditional_rule.sum-t0» (X := (TopologyByExample.RealProjectivePlane)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact165 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ _ Shared02.fact307 Shared02.fact325 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact167 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ Shared02.fact325 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact168 : ¬(Countable TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ Shared02.fact316 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact169 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic15 _ _ _ Shared02.fact313 fact168 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact170 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic219 _ _ _ _ _ Shared02.fact310 Shared02.fact308 Shared02.fact323 Shared02.fact319 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact171 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
private theorem fact172 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ fact171 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact173 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane) :=
  propLogic57 _ _ _ _ Shared02.fact308 Shared02.fact318 fact172 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact174 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem fact175 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h381 : Nonempty TopologyByExample.RealProjectivePlane := condition147
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic24 _ _ _ Shared02.fact317 fact175 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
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
  have h384 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic5 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact168 Shared01.fact178 h385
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
  have h386 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic44 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact193 Shared01.fact168 Shared01.fact177 h387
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
  have h388 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic47 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact169 Shared01.fact186 h389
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
  have h390 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic44 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact193 Shared01.fact168 Shared01.fact177 h391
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
  have h392 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic42 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact173 Shared00.fact193 Shared01.fact176 h393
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
  have h395 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic32 (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact205 Shared01.fact186 h396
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
  have h394 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact168 fact183 h397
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
  have h398 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) fact183 h399
  exact h398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h401 : (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp2))
  have h400 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic51 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) Shared01.fact167 Shared01.fact216 h401
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h403 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h402 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact186 h403
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := by
  have h405 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h404 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := propLogic55 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) fact180 h405
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h407 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (TopologyByExample.CompactOpenHomeoGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp2))
  have h406 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic47 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) Shared01.fact191 Shared01.fact181 h407
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : PreconnectedSpace (sp2) := by
  have h409 : (TopologyByExample.StronglyConnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp2) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h408 : PreconnectedSpace (sp2) := propLogic7 (PreconnectedSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) Shared01.fact185 h409
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.RigidSpace (sp3)) := by
  have h411 : ((TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp3)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h410 : ¬(TopologyByExample.RigidSpace (sp3)) := propLogic53 (TopologyByExample.RigidSpace (sp3)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact208 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := by
  have h413 : ((TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp3)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h412 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) := propLogic53 (TopologyByExample.FiniteHomeomorphismGroup (sp3)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact197 h413
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := by
  have h415 : ((TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp3)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h414 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) := propLogic53 (TopologyByExample.CountableHomeomorphismGroup (sp3)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact175 h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := by
  have h417 : ((TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp3)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h416 : TopologyByExample.AbelianHomeomorphismGroup (sp3) := propLogic27 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact193 h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
  have h419 : ((TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp3)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h418 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) := propLogic53 (TopologyByExample.TorsionHomeomorphismGroup (sp3)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact215 h419
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := by
  have h421 : ((TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp3)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h420 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) := propLogic53 (TopologyByExample.CompactOpenHomeoGroup (sp3)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact217 h421
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : CompactSpace (sp3) := by
  have h425 : (((CompactSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp3))))
  have h424 : CompactSpace (sp3) := propLogic54 (CompactSpace (sp3)) h425
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : T0Space (sp3) := by
  have h427 : ((T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp3)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h426 : T0Space (sp3) := propLogic27 (T0Space (sp3)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact168 h427
  exact h426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.DSpace (sp3)) := by
  have h430 : ((TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp3)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h429 : ¬(TopologyByExample.DSpace (sp3)) := propLogic53 (TopologyByExample.DSpace (sp3)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact220 h430
  exact h429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(T1Space (sp3)) := by
  have h431 : (T1Space (sp3)) → (TopologyByExample.DSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T1Space (sp3) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp3))
  have h428 : ¬(T1Space (sp3)) := propLogic2 (TopologyByExample.DSpace (sp3)) (T1Space (sp3)) fact199 h431
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := by
  have h432 : (CompactSpace (sp3)) → (T0Space (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) → (T1Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : CompactSpace (sp3) := h1
    let : T0Space (sp3) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp3) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp3))
  have h423 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) := propLogic25 (CompactSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) (T0Space (sp3)) (T1Space (sp3)) fact197 fact198 fact200 h432
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := by
  have h433 : (TopologyByExample.HomogeneousSpace (sp3)) → (TopologyByExample.OpenOrbitsSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3))
  have h422 : ¬(TopologyByExample.HomogeneousSpace (sp3)) := propLogic9 (TopologyByExample.HomogeneousSpace (sp3)) (TopologyByExample.OpenOrbitsSpace (sp3)) fact201 h433
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := by
  have h435 : (TopologyByExample.BihomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp3))
  have h434 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) := propLogic51 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.TorsionHomeomorphismGroup (sp3)) fact194 fact195 h435
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := by
  have h437 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) → (TopologyByExample.BihomogeneousSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp3))
  have h436 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp3)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) fact203 h437
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := by
  have h440 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3))))
  have h439 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := propLogic54 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := by
  have h443 : (((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp3)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h442 : ¬(TopologyByExample.BiconnectedSpace (sp3)) := propLogic153 (TopologyByExample.BiconnectedSpace (sp3)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact219 Shared00.fact211 h443
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(Subsingleton (sp3)) := by
  have h444 : (Subsingleton (sp3)) → (TopologyByExample.BiconnectedSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : Subsingleton (sp3) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp3))
  have h441 : ¬(Subsingleton (sp3)) := propLogic2 (TopologyByExample.BiconnectedSpace (sp3)) (Subsingleton (sp3)) fact206 h444
  exact h441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := by
  have h445 : (TopologyByExample.UniquelyHomogeneousSpace (sp3)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) → (Subsingleton (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp3))
  have h438 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) := propLogic76 (TopologyByExample.HomeomorphismFixedPointProperty (sp3)) (Subsingleton (sp3)) (TopologyByExample.UniquelyHomogeneousSpace (sp3)) fact205 fact207 h445
  exact h438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := by
  have h447 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h446 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) := propLogic27 (TopologyByExample.FinitelyManyOrbitsSpace (sp3)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact199 h447
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.ScatteredSpace (sp3)) := by
  have h451 : ((TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h450 : ¬(TopologyByExample.ScatteredSpace (sp3)) := propLogic53 (TopologyByExample.ScatteredSpace (sp3)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared00.fact208 h451
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(DiscreteTopology (sp3)) := by
  have h452 : (DiscreteTopology (sp3)) → (TopologyByExample.ScatteredSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : DiscreteTopology (sp3) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3))
  have h449 : ¬(DiscreteTopology (sp3)) := propLogic9 (DiscreteTopology (sp3)) (TopologyByExample.ScatteredSpace (sp3)) fact210 h452
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := by
  have h453 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (T0Space (sp3)) → (DiscreteTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h2
    let : T0Space (sp3) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp3))
  have h448 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) := propLogic44 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (DiscreteTopology (sp3)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) (T0Space (sp3)) fact194 fact198 fact211 h453
  exact h448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologicalSpace.SeparableSpace (sp3) := by
  have h456 : ((TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-separable» (X := X) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h455 : TopologicalSpace.SeparableSpace (sp3) := propLogic27 (TopologicalSpace.SeparableSpace (sp3)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact173 h456
  exact h455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(Countable (sp3)) := by
  have h458 : ((Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp3)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h457 : ¬(Countable (sp3)) := propLogic53 (Countable (sp3)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact176 h458
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := by
  have h459 : (TopologicalSpace.SeparableSpace (sp3)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3)) → (Countable (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (sp3) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (sp3))
  have h454 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) := propLogic42 (TopologyByExample.AbelianHomeomorphismGroup (sp3)) (Countable (sp3)) (TopologyByExample.CountableDenseHomogeneousSpace (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact213 fact194 fact214 h459
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h465 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.well-filtered-t0-implies-d-space» (X := X) : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h464 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic31 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact168 Shared00.fact220 h465
  exact h464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h466 : (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.sober-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h463 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.WellFilteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact216 h466
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp3)) := by
  have h467 : ((TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-sober» (X := X) : (TopologyByExample.SoberSpace (sp3)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h462 : ¬(TopologyByExample.SoberSpace (sp3)) := propLogic53 (TopologyByExample.SoberSpace (sp3)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact217 h467
  exact h462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(T2Space (sp3)) := by
  have h468 : (T2Space (sp3)) → (TopologyByExample.SoberSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    let : T2Space (sp3) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (sp3))
  have h461 : ¬(T2Space (sp3)) := propLogic2 (TopologyByExample.SoberSpace (sp3)) (T2Space (sp3)) fact218 h468
  exact h461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := by
  have h469 : (T0Space (sp3)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) → (T2Space (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : T0Space (sp3) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp3))
  have h460 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) (T0Space (sp3)) (T2Space (sp3)) fact198 fact219 h469
  exact h460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : PreconnectedSpace (sp3) := by
  have h471 : (((PreconnectedSpace (sp3)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp3))))
  have h470 : PreconnectedSpace (sp3) := propLogic54 (PreconnectedSpace (sp3)) h471
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(SecondCountableTopology (sp3)) := by
  have h474 : ((SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-second-countable» (X := X) : (SecondCountableTopology (sp3)) ↔ (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))
  have h473 : ¬(SecondCountableTopology (sp3)) := propLogic53 (SecondCountableTopology (sp3)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact204 h474
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := by
  have h475 : (TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.SeparableSpace (sp3)) → (SecondCountableTopology (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (sp3) := h1
    let : TopologicalSpace.SeparableSpace (sp3) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (sp3))
  have h472 : ¬(TopologicalSpace.MetrizableSpace (sp3)) := propLogic30 (TopologicalSpace.MetrizableSpace (sp3)) (SecondCountableTopology (sp3)) (TopologicalSpace.SeparableSpace (sp3)) fact213 fact222 h475
  exact h472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(Finite (sp3)) := by
  have h477 : ((Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp3)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h476 : ¬(Finite (sp3)) := propLogic53 (Finite (sp3)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) Shared01.fact195 h477
  exact h476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h479 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp2))))
  have h478 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic96 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp2)) Shared03.fact109 h479
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h481 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2))))
  have h480 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic86 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) Shared01.fact198 h481
  exact h480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h483 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp2))))
  have h482 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic86 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp2)) Shared01.fact194 h483
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition228 : Nonempty Bool := by
  have h486 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h486
  have h485 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h486
    exact (inferInstance))
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty (sp2) := by
  have h488 : Nonempty (sp2) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h487 : Nonempty Bool := condition228
  have h489 : Nonempty (sp2) := condition229
  have h490 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0)))) := by
    clear * - h487 h489
    let X : Type _ := Bool
    let Y : Type _ := sp2
    let : Nonempty Bool := h487
    let : Nonempty (sp2) := h489
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0))))
  have h484 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic122 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp2)) Shared03.fact93 Shared03.fact87 Shared01.fact167 Shared01.fact202 h490
  exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h492 : (((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2))))
  have h491 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic86 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) Shared01.fact216 h492
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h494 : (((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp2))))
  have h493 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic86 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp2)) Shared01.fact181 h494
  exact h493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h496 : Nonempty Bool := condition228
  have h497 : Nonempty (sp2) := condition229
  have h498 : (((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp2))) ∧ ((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool))) := by
    clear * - h496 h497
    let X : Type _ := Bool
    let Y : Type _ := sp2
    let : Nonempty Bool := h496
    let : Nonempty (sp2) := h497
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp2))) ∧ ((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool)))
  have h495 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic220 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp2)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp2)) Shared03.fact118 Shared01.fact217 h498
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h500 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h499 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact233 h500
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(PreconnectedSpace (sp0)) := by
  have h503 : Nonempty Bool := condition228
  have h504 : Nonempty (sp2) := condition229
  have h505 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h503 h504
    let X : Type _ := Bool
    let Y : Type _ := sp2
    let : Nonempty Bool := h503
    let : Nonempty (sp2) := h504
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h502 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h505
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TotallySeparatedSpace (sp0)) := by
  have h507 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace Bool) ∧ (TotallySeparatedSpace (sp2)))
  have h506 : ¬(TotallySeparatedSpace (sp0)) := propLogic91 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp2)) Shared01.fact218 h507
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h508 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h501 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact235 fact236 h508
  exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(DiscreteTopology (sp0)) := by
  have h511 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (sp2)))
  have h510 : ¬(DiscreteTopology (sp0)) := propLogic91 (DiscreteTopology (sp0)) (DiscreteTopology Bool) (DiscreteTopology (sp2)) Shared01.fact192 h511
  exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h512 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h509 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic92 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact235 fact238 h512
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h514 : (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h513 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic19 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) Shared03.fact102 Shared01.fact200 h514
  exact h513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h516 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (sp2)))
  have h515 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp2)) Shared03.fact108 Shared01.fact207 h516
  exact h515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h518 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h517 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic100 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) Shared03.fact103 fact188 h518
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h520 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)))
  have h519 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic91 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) Shared01.fact210 h520
  exact h519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h522 : (((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp2)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp2)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp2))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp2))) ∧ ((TopologyByExample.HasIsolatedPoint (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp2)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (sp2)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (sp2))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.RigidSpace (sp0))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology (sp2))) ∧ ((TopologyByExample.HasIsolatedPoint (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (DiscreteTopology Bool)))
  have h521 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic221 (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace Bool) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology Bool) (DiscreteTopology (sp2)) (TopologyByExample.HasIsolatedPoint Bool) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp2)) (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (sp2)) Shared03.fact112 Shared01.fact190 Shared03.fact93 Shared01.fact202 Shared01.fact193 h522
  exact h521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(CompletelyRegularSpace (sp0)) := by
  have h525 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (sp2)))
  have h524 : ¬(CompletelyRegularSpace (sp0)) := propLogic91 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp2)) Shared01.fact189 h525
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h526 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h523 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact245 h526
  exact h523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : T1Space (sp0) := by
  have h528 : ((T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space Bool) ∧ (T1Space (sp2)))
  have h527 : T1Space (sp0) := propLogic95 (T1Space (sp0)) (T1Space Bool) (T1Space (sp2)) Shared03.fact116 Shared01.fact182 h528
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(T2Space (sp0)) := by
  have h530 : ((T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space Bool) ∧ (T2Space (sp2)))
  have h529 : ¬(T2Space (sp0)) := propLogic91 (T2Space (sp0)) (T2Space Bool) (T2Space (sp2)) Shared01.fact211 h530
  exact h529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(CompactSpace (sp0)) := by
  have h532 : ((CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace Bool) ∧ (CompactSpace (sp2)))
  have h531 : ¬(CompactSpace (sp0)) := propLogic91 (CompactSpace (sp0)) (CompactSpace Bool) (CompactSpace (sp2)) Shared01.fact180 h532
  exact h531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h534 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (sp2)))
  have h533 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic91 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp2)) Shared01.fact206 h534
  exact h533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(Finite (sp0)) := by
  have h536 : ((Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite Bool) ∧ (Finite (sp2)))
  have h535 : ¬(Finite (sp0)) := propLogic91 (Finite (sp0)) (Finite Bool) (Finite (sp2)) Shared01.fact196 h536
  exact h535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : T0Space (sp0) := by
  have h538 : ((T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp2))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := sp2
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space Bool) ∧ (T0Space (sp2)))
  have h537 : T0Space (sp0) := propLogic95 (T0Space (sp0)) (T0Space Bool) (T0Space (sp2)) Shared03.fact114 Shared01.fact183 h538
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition253 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h540 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition254 : Nonempty (ℕ → ℝ) := by
  have h542 : Nonempty (ℕ → ℝ) := inferInstance
  exact h542
private theorem fact255 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h541 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h543 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact72 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact256 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h546 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h547 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact65 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact257 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h550 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h551 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact61 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact258 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h554 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h555 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact51 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact259 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h558 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h559 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact50 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact260 : T2Space (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact162 («conditional_rule.countable-power-t2» (X := (ℝ)))
private theorem fact261 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
private theorem fact262 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h564 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  propLogic171 _ _ _ _ Shared01.fact74 fact260 fact261 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact263 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic7 _ _ Shared01.fact144 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact264 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact60 fact263 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact265 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact266 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
private theorem fact267 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact49 fact266 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact268 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h576 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h577 : Nonempty (ℕ → ℝ) := condition254
  propLogic89 _ _ _ Shared01.fact70 («conditional_rule.product-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact269 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h580 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h581 : Nonempty (ℕ → ℝ) := condition254
  propLogic89 _ _ _ Shared01.fact77 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact270 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact268 fact269 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (sp4)) (h2 := h2))
private theorem fact271 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h585 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h586 : Nonempty (ℕ → ℝ) := condition254
  propLogic213 _ _ _ _ _ Shared01.fact60 Shared01.fact78 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact272 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℝ) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℝ)))
private theorem fact273 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact66 fact272 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact274 : TopologyByExample.OpenOrbitsSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → ℝ)))
private theorem fact275 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact69 fact274 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact276 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h597 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h598 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ Shared01.fact68 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact277 : T1Space (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact163 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact278 : T1Space (sp4) :=
  propLogic19 _ _ _ Shared01.fact75 fact277 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact279 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact139 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact280 : PreconnectedSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact57 fact279 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact281 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic156 _ _ _ _ _ fact278 fact280 fact269 fact268 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (sp4)) (h4 := h4))
private theorem fact282 : T2Space (sp4) :=
  propLogic19 _ _ _ Shared01.fact74 fact260 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact283 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact161 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact284 : SecondCountableTopology (sp4) :=
  propLogic19 _ _ _ Shared01.fact73 fact283 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact285 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ Shared01.fact131 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
private theorem fact286 : RegularSpace ℝ :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
private theorem fact287 : RegularSpace (ℕ → ℝ) :=
  propLogic27 _ _ fact286 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact288 : RegularSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact71 fact287 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact289 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact137 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact290 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact56 fact289 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact291 : BaireSpace (sp4) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp4)))
private theorem fact292 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ Shared01.fact77 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact293 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h634 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h635 : Nonempty (ℕ → ℝ) := condition254
  propLogic96 _ _ _ fact292 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact294 : ¬(LocallyConnectedSpace (sp4)) :=
  have _h638 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h639 : Nonempty (ℕ → ℝ) := condition254
  propLogic89 _ _ _ Shared01.fact62 («conditional_rule.product-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact295 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic126 _ _ _ _ _ _ _ _ fact282 fact284 fact264 fact288 fact291 fact293 fact294 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp4)) (h7 := h7))
private theorem fact296 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic19 _ _ _ Shared01.fact48 fact265 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact297 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic53 _ _ Shared01.fact136 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact298 : ¬(CompactSpace (sp4)) :=
  have _h647 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h648 : Nonempty (ℕ → ℝ) := condition254
  propLogic91 _ _ _ fact297 («conditional_rule.product-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact299 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact156 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact300 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic19 _ _ _ Shared01.fact54 fact299 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact301 : ¬(DiscreteTopology (sp4)) :=
  have _h655 : Nonempty (ℕ → ℝ) := condition254
  propLogic55 _ _ Shared01.fact63 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact302 : ¬(Finite (sp4)) :=
  have _h658 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition253
  have _h659 : Nonempty (ℕ → ℝ) := condition254
  propLogic89 _ _ _ Shared01.fact64 («conditional_rule.product-finite» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact303 : T0Space (ℕ → ℝ) :=
  propLogic27 _ _ Shared01.fact164 («conditional_rule.countable-power-t0» (X := (ℝ)))
private theorem fact304 : T0Space (sp4) :=
  propLogic19 _ _ _ Shared01.fact76 fact303 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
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
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared01.fact160, Shared01.fact150, Shared01.fact145, Shared01.fact134, Shared01.fact133, fact5, Shared01.fact144, Shared01.fact132, fact134, fact135, Shared01.fact151, Shared01.fact158, Shared01.fact152, Shared01.fact157, fact99, Shared01.fact131, Shared01.fact163, Shared01.fact162, Shared01.fact136, Shared01.fact139, Shared01.fact156, Shared01.fact147, Shared01.fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared01.fact160) (dec_false Shared01.fact150) (dec_false Shared01.fact145) (dec_false Shared01.fact134) (dec_false Shared01.fact133) (dec_true fact5) (dec_true Shared01.fact144) (dec_true Shared01.fact132) (dec_true fact134) (dec_false fact135) (dec_true Shared01.fact151) (dec_true Shared01.fact158) (dec_false Shared01.fact152) (dec_true Shared01.fact157) (dec_true fact99) (dec_true Shared01.fact131) (dec_true Shared01.fact163) (dec_true Shared01.fact162) (dec_false Shared01.fact136) (dec_true Shared01.fact139) (dec_true Shared01.fact156) (dec_false Shared01.fact147) (dec_false Shared01.fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared01.fact164, realises27⟩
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
theorem witness74 : (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (T1Space TopologyByExample.RealProjectivePlane) ∧ (T2Space TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(Finite TopologyByExample.RealProjectivePlane)) := ⟨fact166, fact167, fact169, fact165, Shared02.fact325, fact141, Shared02.fact313, Shared02.fact307, fact170, fact173, Shared02.fact314, Shared02.fact320, Shared02.fact317, Shared02.fact319, Shared02.fact311, fact176, Shared02.fact324, Shared02.fact323, Shared02.fact308, Shared02.fact310, Shared02.fact318, fact172, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  Core.mk_realises 2063840 (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_false fact165) (dec_false Shared02.fact325) (dec_true fact141) (dec_true Shared02.fact313) (dec_true Shared02.fact307) (dec_true fact170) (dec_false fact173) (dec_true Shared02.fact314) (dec_true Shared02.fact320) (dec_true Shared02.fact317) (dec_true Shared02.fact319) (dec_true Shared02.fact311) (dec_false fact176) (dec_true Shared02.fact324) (dec_true Shared02.fact323) (dec_true Shared02.fact308) (dec_true Shared02.fact310) (dec_true Shared02.fact318) (dec_false fact172) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2063840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, Shared02.fact322, realises74⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨Shared01.fact208, Shared01.fact197, Shared01.fact175, Shared00.fact193, Shared01.fact215, Shared00.fact217, Shared01.fact170, fact178, fact179, Shared01.fact169, Shared01.fact199, Shared01.fact171, fact180, fact181, fact182, fact184, Shared01.fact178, fact183, Shared01.fact179, Shared00.fact219, fact185, Shared01.fact177, Shared01.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false Shared01.fact208) (dec_false Shared01.fact197) (dec_false Shared01.fact175) (dec_true Shared00.fact193) (dec_false Shared01.fact215) (dec_false Shared00.fact217) (dec_true Shared01.fact170) (dec_false fact178) (dec_false fact179) (dec_true Shared01.fact169) (dec_true Shared01.fact199) (dec_true Shared01.fact171) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_false Shared01.fact178) (dec_false fact183) (dec_false Shared01.fact179) (dec_true Shared00.fact219) (dec_false fact185) (dec_false Shared01.fact177) (dec_false Shared01.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared01.fact168, realises76⟩
-- 00010010011100001001000: refined-real-layers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := ⟨Shared01.fact209, Shared01.fact198, Shared01.fact194, Shared01.fact167, Shared01.fact216, Shared01.fact181, Shared01.fact201, fact186, fact187, Shared01.fact191, Shared01.fact200, Shared01.fact207, fact188, Shared01.fact210, Shared01.fact193, fact189, Shared01.fact182, Shared01.fact211, Shared01.fact180, fact190, Shared01.fact206, Shared01.fact192, Shared01.fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (593480 : Nat).testBit i.val) :=
  Core.mk_realises 593480 (dec_false Shared01.fact209) (dec_false Shared01.fact198) (dec_false Shared01.fact194) (dec_true Shared01.fact167) (dec_false Shared01.fact216) (dec_false Shared01.fact181) (dec_true Shared01.fact201) (dec_false fact186) (dec_false fact187) (dec_true Shared01.fact191) (dec_true Shared01.fact200) (dec_true Shared01.fact207) (dec_false fact188) (dec_false Shared01.fact210) (dec_false Shared01.fact193) (dec_false fact189) (dec_true Shared01.fact182) (dec_false Shared01.fact211) (dec_false Shared01.fact180) (dec_true fact190) (dec_false Shared01.fact206) (dec_false Shared01.fact192) (dec_false Shared01.fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, Shared01.fact183, realises77⟩
-- 00010000001010000011000: open-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact202, fact203, fact204, fact208, fact209, fact201, fact205, fact212, fact215, fact220, fact200, fact219, fact197, fact221, fact223, fact211, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (791560 : Nat).testBit i.val) :=
  Core.mk_realises 791560 (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact208) (dec_true fact209) (dec_false fact201) (dec_true fact205) (dec_false fact212) (dec_false fact215) (dec_false fact220) (dec_false fact200) (dec_false fact219) (dec_true fact197) (dec_true fact221) (dec_false fact223) (dec_false fact211) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact198, realises163⟩
-- 00010000001100001000000: sum(finite-discrete, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact225, fact226, fact227, fact230, fact231, fact232, fact233, fact234, fact237, fact239, fact240, fact241, fact242, fact243, fact244, fact246, fact247, fact248, fact249, fact235, fact250, fact238, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (68616 : Nat).testBit i.val) :=
  Core.mk_realises 68616 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact235) (dec_false fact250) (dec_false fact238) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68616 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact252, realises164⟩
-- 00000011001100011101100: product(dyadic-solenoid, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T1Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T2Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (PreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(Finite ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) := ⟨fact255, fact256, fact257, fact258, fact259, fact262, fact264, fact267, fact270, fact271, fact273, fact275, fact276, fact281, fact295, fact296, fact278, fact282, fact298, fact280, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  Core.mk_realises 1805504 (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact262) (dec_true fact264) (dec_true fact267) (dec_false fact270) (dec_false fact271) (dec_true fact273) (dec_true fact275) (dec_false fact276) (dec_false fact281) (dec_false fact295) (dec_true fact296) (dec_true fact278) (dec_true fact282) (dec_false fact298) (dec_true fact280) (dec_true fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), inferInstance, fact304, realises186⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
