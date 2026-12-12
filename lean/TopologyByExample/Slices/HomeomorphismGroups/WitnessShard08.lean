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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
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
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic95 _ _ Shared00.fact68 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ Shared00.fact57 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ Shared00.fact52 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ Shared00.fact39 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ Shared00.fact38 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic9 _ _ Shared00.fact42 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h15 : Nonempty ℝ := condition6
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact8 : T0Space (sp0) :=
  propLogic9 _ _ Shared00.fact71 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact9 : ¬(T1Space (sp0)) :=
  have _h21 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic9 _ _ Shared00.fact58 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h31 : Nonempty ℝ := condition6
  propLogic83 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic84 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h38 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact18 : ¬(T2Space (sp0)) :=
  have _h42 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact20 : ¬(CompactSpace (sp0)) :=
  propLogic95 _ _ Shared00.fact41 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact21 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic84 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact22 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact24 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h55 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact25 : ¬(DiscreteTopology (sp0)) :=
  propLogic12 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact26 : ¬(Finite (sp0)) :=
  propLogic95 _ _ Shared00.fact56 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic95 _ _ Shared00.fact68 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ Shared00.fact57 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ Shared00.fact52 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ Shared00.fact39 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ Shared00.fact38 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic9 _ _ Shared00.fact42 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h73 : Nonempty ℝ := condition6
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact34 : T0Space (sp1) :=
  propLogic9 _ _ Shared00.fact71 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact35 : ¬(T1Space (sp1)) :=
  have _h79 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact38 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic9 _ _ Shared00.fact58 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact40 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h89 : Nonempty ℝ := condition6
  propLogic83 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact41 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact42 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact43 : SecondCountableTopology ℝ :=
  propLogic0 _ _ Shared00.fact55 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
private theorem fact44 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem fact45 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h100 : Nonempty ℝ := condition6
  propLogic110 _ _ fact44 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact46 : ¬(T2Space (sp1)) :=
  have _h104 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ _ fact34 fact46 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact48 : CompactSpace (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact49 : PreconnectedSpace (sp1) :=
  propLogic84 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact50 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h112 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact51 : ¬(DiscreteTopology (sp1)) :=
  have _h115 : Nonempty ℝ := condition6
  propLogic52 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact52 : ¬(Finite (sp1)) :=
  propLogic95 _ _ Shared00.fact56 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact53 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact56 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact54 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact49 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact48 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact39 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic64 _ _ _ Shared02.fact62 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nonempty ℕ := by
  have h132 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h132
  have h131 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h132
    exact (inferInstance))
  exact h131
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h130 : Nonempty ℝ := condition6
  have _h133 : Nonempty ℕ := condition58
  propLogic65 _ _ _ _ _ Shared02.fact37 Shared00.fact42 Shared02.fact43 Shared00.fact59 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h136 : Nonempty ℝ := condition6
  have _h137 : Nonempty ℕ := condition58
  propLogic126 _ _ _ _ _ Shared00.fact72 Shared02.fact65 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic12 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact62 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h143 : Nonempty ℝ := condition6
  have _h144 : Nonempty ℕ := condition58
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact63 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic89 _ _ _ Shared00.fact73 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic54 _ _ _ fact62 fact63 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact65 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic89 _ _ _ Shared00.fact54 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact66 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic45 _ _ _ fact62 fact65 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact67 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic26 _ _ _ Shared00.fact58 Shared02.fact51 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact68 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact66 Shared02.fact55 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact69 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic90 _ _ _ Shared00.fact60 Shared02.fact52 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact70 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic26 _ _ _ Shared00.fact65 Shared02.fact54 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact71 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic26 _ _ _ Shared00.fact50 Shared02.fact47 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic12 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact73 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact70 Shared02.fact61 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact74 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact69 Shared02.fact60 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact75 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared02.fact42 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact76 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact64 Shared02.fact53 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact77 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic67 _ _ _ Shared02.fact38 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact78 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared00.fact71 Shared02.fact59 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact79 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic24 _ _ _ _ fact44 Shared00.fact50 Shared00.fact54 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (ℝ)))
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact9, fact18, fact20, fact22, fact23, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact9) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact8, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact45, fact47, fact35, fact46, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact45) (dec_false fact47) (dec_false fact35) (dec_false fact46) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact34, realises12⟩
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact53, fact54, fact55, fact56, fact57, fact59, fact60, fact61, fact64, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact62, fact76, fact65, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact64) (dec_false fact66) (dec_true fact67) (dec_true fact68) (dec_false fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_false fact62) (dec_true fact76) (dec_false fact65) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact78, realises17⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact68, Shared00.fact57, Shared00.fact52, Shared00.fact39, Shared00.fact38, Shared00.fact42, Shared00.fact51, Shared00.fact37, fact79, fact80, Shared00.fact58, Shared00.fact66, Shared00.fact60, Shared00.fact65, Shared00.fact50, Shared00.fact36, Shared00.fact70, Shared00.fact69, Shared00.fact41, Shared00.fact45, Shared00.fact64, Shared00.fact54, Shared00.fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact68) (dec_false Shared00.fact57) (dec_false Shared00.fact52) (dec_false Shared00.fact39) (dec_false Shared00.fact38) (dec_true Shared00.fact42) (dec_true Shared00.fact51) (dec_true Shared00.fact37) (dec_true fact79) (dec_false fact80) (dec_true Shared00.fact58) (dec_true Shared00.fact66) (dec_false Shared00.fact60) (dec_true Shared00.fact65) (dec_true Shared00.fact50) (dec_true Shared00.fact36) (dec_true Shared00.fact70) (dec_true Shared00.fact69) (dec_false Shared00.fact41) (dec_true Shared00.fact45) (dec_true Shared00.fact64) (dec_false Shared00.fact54) (dec_false Shared00.fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact71, realises27⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
