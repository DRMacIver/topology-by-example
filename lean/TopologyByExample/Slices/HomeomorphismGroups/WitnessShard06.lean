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
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
/-!
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev sp1 := (ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp2 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp4 := (TopologyByExample.Appert) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp6 := (ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp7 := (ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev sp8 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic14 _ _ _ Shared01.fact53 Shared01.fact74 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact1 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic90 _ _ _ Shared01.fact70 Shared01.fact77 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact2 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic176 _ _ _ _ _ Shared01.fact57 Shared01.fact53 Shared01.fact74 fact1 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ Shared01.fact73 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic19 _ _ _ Shared01.fact71 Shared01.fact55 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic50 _ _ _ _ _ _ Shared01.fact56 fact3 Shared01.fact57 fact4 Shared01.fact62 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic23 _ _ _ Shared03.fact104 Shared03.fact87 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact7 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact8 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact9 : Subsingleton Empty := inferInstance
private theorem fact10 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact11 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact12 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact14 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact15 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact16 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact17 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic15 _ _ _ fact9 fact20 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact22 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact23 : DiscreteTopology Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic7 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact25 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact26 : T2Space Empty :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact27 : T1Space Empty :=
  propLogic7 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact28 : Finite Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact29 : CompactSpace Empty :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact30 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact31 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact32 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact33 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Empty)))
private theorem fact34 : T0Space Empty :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ Shared02.fact40 Shared02.fact41 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact37 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ fact36 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact38 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ Shared02.fact40 Shared02.fact41 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact39 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact40 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact39 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact41 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact38 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact42 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact35 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic32 _ _ _ Shared02.fact40 Shared02.fact41 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact44 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic53 _ _ fact43 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact45 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic177 _ _ Shared02.fact40 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty (WithDiscreteTopology ℝ) := by
  have h81 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h81
  have h82 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h81
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h82
  have h80 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h81
    let h_infinite := h82
    exact (inferInstance))
  exact h80
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h83 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact48 : T0Space (sp3) :=
  propLogic27 _ _ Shared02.fact78 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact49 : ¬(T1Space (sp3)) :=
  have _h89 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ Shared02.fact49 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic27 _ _ fact53 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact55 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h101 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact56 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact57 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact58 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic53 _ _ Shared02.fact59 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact59 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic66 _ _ fact58 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact60 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h113 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact62 : ¬(T2Space (sp3)) :=
  have _h117 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact63 : CompactSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact64 : PreconnectedSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h124 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact66 : ¬(DiscreteTopology (sp3)) :=
  have _h127 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact67 : ¬(Finite (sp3)) :=
  propLogic53 _ _ Shared02.fact41 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic110 _ _ _ Shared03.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nontrivial TopologyByExample.FourPointCrown := by
  have h134 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty Bool := by
  have h137 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h137
  have h136 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h137
    exact (inferInstance))
  exact h136
private theorem fact71 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h135 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h138 : Nonempty Bool := condition70
  propLogic178 _ _ _ _ _ Shared00.fact147 Shared03.fact118 Shared00.fact148 Shared03.fact99 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact72 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h141 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h142 : Nonempty Bool := condition70
  propLogic178 _ _ _ _ _ Shared00.fact147 Shared03.fact118 Shared00.fact149 Shared03.fact100 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact73 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h145 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h146 : Nonempty Bool := condition70
  propLogic111 _ _ _ _ _ Shared00.fact147 Shared03.fact118 Shared00.fact138 Shared03.fact87 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact74 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h149 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h150 : Nonempty Bool := condition70
  propLogic178 _ _ _ _ _ Shared00.fact147 Shared03.fact118 Shared00.fact160 Shared03.fact117 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact75 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h153 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h154 : Nonempty Bool := condition70
  propLogic111 _ _ _ _ _ Shared00.fact147 Shared03.fact118 Shared00.fact141 Shared03.fact94 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h157 : Nontrivial TopologyByExample.FourPointCrown := condition69
  have _h158 : Nonempty Bool := condition70
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 Shared03.fact118 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact77 : T0Space (sp8) :=
  propLogic105 _ _ _ Shared00.fact142 Shared03.fact114 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact78 : ¬(T1Space (sp8)) :=
  propLogic104 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic5 _ _ _ fact77 fact78 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty TopologyByExample.FourPointCrown := by
  have h168 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h168
private theorem fact81 : ¬(PreconnectedSpace (sp8)) :=
  have _h169 : Nonempty TopologyByExample.FourPointCrown := condition80
  have _h170 : Nonempty Bool := condition70
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact82 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic104 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact83 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact81 fact82 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact84 : ¬(DiscreteTopology (sp8)) :=
  propLogic104 _ _ _ Shared00.fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact85 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact81 fact84 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact86 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic80 _ _ _ Shared00.fact153 Shared03.fact102 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic104 _ _ _ Shared00.fact155 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  propLogic106 _ _ _ Shared00.fact154 Shared03.fact103 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact89 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic104 _ _ _ Shared00.fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact90 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic179 _ _ _ _ _ _ _ Shared00.fact158 Shared03.fact111 Shared00.fact157 Shared00.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact91 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic104 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact91 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact93 : ¬(T2Space (sp8)) :=
  propLogic104 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact94 : CompactSpace (sp8) :=
  propLogic105 _ _ _ Shared00.fact140 Shared03.fact92 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic104 _ _ _ Shared00.fact151 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact96 : Finite (sp8) :=
  propLogic105 _ _ _ Shared00.fact139 Shared03.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact97 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic86 _ _ _ Shared02.fact302 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact98 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared02.fact299 («conditional_rule.sum-finite-homeo-reflects» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact99 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared02.fact295 («conditional_rule.sum-countable-homeo-reflects» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact100 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared02.fact284 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact101 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared02.fact305 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact102 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic86 _ _ _ Shared02.fact290 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact103 : TopologyByExample.UltraconnectedSpace (sp3) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact104 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (sp3)))
private theorem fact105 : PreconnectedSpace (sp3) :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nontrivial (sp3) := by
  have h219 : Nontrivial (sp3) := inferInstance
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h221 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h221
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h220 : Nontrivial (sp3) := condition106
  have _h222 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition107
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact105 Shared02.fact306 («conditional_rule.sum-connected-td-symmetry» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact109 : TopologyByExample.DSpace (sp3) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
private theorem fact110 : T0Space (sp3) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (sp3)))
private theorem fact111 : T0Space (sp0) :=
  propLogic95 _ _ _ fact110 Shared02.fact304 («conditional_rule.sum-t0» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact112 : AlexandrovDiscrete (sp3) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact113 : TopologyByExample.AlmostDiscreteSpace (sp3) :=
  have h234 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h234
  have h235 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h234
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h235
  have h236 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h234
    let h_nontrivial := h235
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h236
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h234
    let h_nontrivial := h235
    let h_nonempty := h236
    exact (inferInstance))
private theorem fact114 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ fact113 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (sp3)))
private theorem fact115 : ¬(T1Space (sp3)) :=
  propLogic32 _ _ _ fact112 fact114 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp3)))
private theorem fact116 : ¬(T1Space (sp0)) :=
  propLogic89 _ _ _ fact115 («conditional_rule.sum-t1» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ _ fact111 fact116 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty (sp3) := by
  have h243 : Nonempty (sp3) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h243
private theorem fact119 : ¬(PreconnectedSpace (sp0)) :=
  have _h244 : Nonempty (sp3) := condition118
  have _h245 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition107
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact120 : CompactSpace (sp3) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact121 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp3)))
private theorem fact122 : FirstCountableTopology (sp3) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp3)))
private theorem fact123 : ¬(Countable (sp3)) :=
  have h256 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h256
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h256
    exact (not_countable))
private theorem fact124 : ¬(T2Space (sp3)) :=
  propLogic180 _ _ _ _ _ fact120 fact121 fact122 fact123 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp3)))
private theorem fact125 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp3)))
private theorem fact126 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic89 _ _ _ fact125 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact127 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact119 fact126 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact128 : ¬(DiscreteTopology (sp0)) :=
  propLogic91 _ _ _ Shared02.fact296 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact129 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact119 fact128 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact130 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h266 : Nontrivial (sp3) := condition106
  have _h267 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition107
  propLogic93 _ _ _ _ fact105 Shared02.fact306 Shared02.fact300 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact131 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact301 («conditional_rule.sum-open-orbits» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact132 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (sp3)))
private theorem fact133 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h274 : Nontrivial (sp3) := condition106
  have _h275 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition107
  propLogic94 _ _ _ _ fact105 Shared02.fact306 fact132 («conditional_rule.sum-ctd-hfpp-left» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact134 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact303 («conditional_rule.sum-strongly-locally-homogeneous» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact135 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic32 _ _ _ fact113 fact123 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (sp3)) (h2 := h2))
private theorem fact136 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp3)))
private theorem fact137 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ fact136 («conditional_rule.sum-separable» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact138 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic66 _ _ fact137 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact139 : TopologyByExample.StronglyConnectedSpace (sp3) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (sp3)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp3)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
private theorem fact141 : ¬(IndiscreteTopology (sp3)) :=
  propLogic9 _ _ fact140 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact142 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic47 _ _ _ fact139 fact141 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (sp3)))
private theorem fact143 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic89 _ _ _ fact142 («conditional_rule.sum-completely-regular» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact144 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact143 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact145 : ¬(T2Space (sp0)) :=
  propLogic89 _ _ _ fact124 («conditional_rule.sum-t2» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact146 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared02.fact282 («conditional_rule.sum-compact» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact147 : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.not_perfectlyNormalSpace
private theorem fact148 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic9 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact149 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic91 _ _ _ fact148 («conditional_rule.sum-metrizable» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact150 : ¬(Finite (sp0)) :=
  propLogic91 _ _ _ Shared02.fact283 («conditional_rule.sum-finite» (X := (sp3)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h308 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition152 : Nonempty TopologyByExample.ErdosSpace := by
  have h310 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h310
private theorem fact153 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have _h309 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h311 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact76 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact154 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  have _h314 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h315 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact68 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact155 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  have _h318 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h319 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact62 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact156 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  have _h322 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h323 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact36 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact157 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  have _h326 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h327 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact82 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact158 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact159 : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact160 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  have _h332 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic123 _ _ _ _ Shared02.fact46 fact159 Shared02.fact53 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact161 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
private theorem fact162 : TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact163 : TopologyByExample.HomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact164 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact50 fact163 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact39 fact162 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact166 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact167 : TotallySeparatedSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact86 fact166 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact168 : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) :=
  propLogic13 _ _ _ fact167 fact164 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp1)))
private theorem fact169 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  have _h347 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h348 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic124 _ _ _ _ _ Shared02.fact50 Shared02.fact87 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact170 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact69 fact170 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact172 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact75 fact172 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact174 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h359 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h360 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic102 _ _ _ Shared02.fact71 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact175 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem fact176 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h364 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h365 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic113 _ _ _ fact175 («conditional_rule.product-zero-dimensional» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact177 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic24 _ _ _ fact167 fact176 (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X := (sp1)))
private theorem fact178 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h370 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic55 _ _ Shared02.fact60 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact179 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic66 _ _ fact178 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact180 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → WithDiscreteTopology ℝ) :=
  propLogic147 _ _ Shared02.fact37 («conditional_rule.countable-power-admits-compatible-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact181 : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) :=
  propLogic80 _ _ _ fact180 fact161 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact182 : T1Space TopologyByExample.ErdosSpace :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact183 : T1Space (sp1) :=
  propLogic80 _ _ _ Shared02.fact81 fact182 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact184 : T2Space (sp1) :=
  propLogic80 _ _ _ Shared02.fact46 fact159 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact185 : ¬(CompactSpace (sp1)) :=
  have _h384 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h385 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic104 _ _ _ Shared02.fact43 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact186 : ¬(PreconnectedSpace (sp1)) :=
  have _h388 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h389 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic104 _ _ _ Shared02.fact56 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact187 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic80 _ _ _ Shared02.fact74 fact158 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact188 : ¬(DiscreteTopology (sp1)) :=
  have _h394 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic55 _ _ Shared02.fact63 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact189 : ¬(Finite (sp1)) :=
  have _h397 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition151
  have _h398 : Nonempty TopologyByExample.ErdosSpace := condition152
  propLogic104 _ _ _ Shared02.fact67 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact190 : T0Space TopologyByExample.ErdosSpace :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact191 : T0Space (sp1) :=
  propLogic80 _ _ _ Shared02.fact79 fact190 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact193 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact194 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact195 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact196 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nontrivial (CofiniteTopology ℕ) := by
  have h416 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h416
  have h415 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h416
    exact (inferInstance))
  exact h415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h418 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h418
private theorem fact199 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h417 : Nontrivial (CofiniteTopology ℕ) := condition197
  have _h419 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic115 _ _ _ _ _ Shared01.fact14 Shared03.fact149 Shared01.fact7 Shared03.fact131 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h422 : Nontrivial (CofiniteTopology ℕ) := condition197
  have _h423 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 Shared03.fact149 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact200 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty (CofiniteTopology ℕ) := by
  have h430 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h430
  have h429 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h430
    exact (inferInstance))
  exact h429
private theorem fact203 : ¬(PreconnectedSpace (sp2)) :=
  have _h431 : Nonempty (CofiniteTopology ℕ) := condition202
  have _h432 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact205 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact203 fact204 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact206 : ¬(DiscreteTopology (sp2)) :=
  propLogic89 _ _ _ Shared01.fact4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact207 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact203 fact206 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact208 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact19 Shared03.fact134 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact209 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact141 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact210 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h446 : Nontrivial (CofiniteTopology ℕ) := condition197
  have _h447 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic94 _ _ _ _ Shared01.fact14 Shared03.fact149 Shared03.fact139 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact211 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact146 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact213 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic66 _ _ fact212 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact214 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact214 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact216 : T1Space (sp2) :=
  propLogic95 _ _ _ Shared01.fact1 Shared03.fact124 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact217 : ¬(T2Space (sp2)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact218 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared01.fact6 Shared03.fact130 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact220 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ Shared01.fact17 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact221 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared01.fact2 Shared03.fact147 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact222 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ Shared03.fact120 Shared03.fact136 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact223 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact222 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact224 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact225 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact226 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space :=
  propLogic66 _ _ Shared03.fact145 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
private theorem fact227 : ¬(Subsingleton TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ Shared03.fact136 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact228 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space) :=
  propLogic24 _ _ _ Shared03.fact139 fact227 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact229 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact230 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact231 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic18 _ _ _ _ fact230 Shared03.fact123 Shared03.fact120 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact232 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ Shared03.fact126 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact233 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic102 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact236 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared00.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact237 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared00.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact238 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact239 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic102 _ _ _ Shared00.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nonempty (ℕ → ℕ) := by
  have h506 : Nonempty (ℕ → ℕ) := inferInstance
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h508 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h508
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h507 : Nonempty (ℕ → ℕ) := condition240
  have _h509 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact45 Shared01.fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h516 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h516
private theorem fact245 : ¬(PreconnectedSpace (sp6)) :=
  have _h515 : Nonempty (ℕ → ℕ) := condition240
  have _h517 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition244
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact246 : ¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ Shared01.fact77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact248 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic113 _ _ _ fact247 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact249 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact245 fact248 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact250 : ¬(DiscreteTopology (sp6)) :=
  propLogic104 _ _ _ Shared00.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact251 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact245 fact250 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact252 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic80 _ _ _ Shared00.fact27 Shared01.fact66 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact253 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic105 _ _ _ Shared00.fact34 Shared01.fact69 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact254 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic106 _ _ _ Shared00.fact29 Shared01.fact68 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact255 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic113 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact256 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h539 : Nonempty (ℕ → ℕ) := condition240
  have _h540 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact38 fact3 Shared00.fact45 Shared01.fact57 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact258 : T1Space (sp6) :=
  propLogic105 _ _ _ Shared00.fact41 Shared01.fact75 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact259 : T2Space (sp6) :=
  propLogic105 _ _ _ Shared00.fact42 Shared01.fact74 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact260 : ¬(CompactSpace (sp6)) :=
  propLogic104 _ _ _ Shared00.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact261 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic105 _ _ _ Shared00.fact33 Shared01.fact54 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact262 : ¬(Finite (sp6)) :=
  propLogic104 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact263 : T0Space (sp6) :=
  propLogic105 _ _ _ Shared00.fact4 Shared01.fact76 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty TopologyByExample.Appert := by
  have h557 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h557
private theorem fact265 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h558 : Nonempty TopologyByExample.Appert := condition264
  have _h559 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic96 _ _ _ Shared02.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact266 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h562 : Nonempty TopologyByExample.Appert := condition264
  have _h563 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic96 _ _ _ Shared02.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact267 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h566 : Nonempty TopologyByExample.Appert := condition264
  have _h567 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic96 _ _ _ Shared02.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact268 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h570 : Nonempty TopologyByExample.Appert := condition264
  have _h571 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic96 _ _ _ Shared02.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact269 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h574 : Nonempty TopologyByExample.Appert := condition264
  have _h575 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic96 _ _ _ Shared02.fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact270 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact1 Shared02.fact64 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact271 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ Shared02.fact40 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (WithDiscreteTopology ℝ)))
private theorem fact272 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact271 Shared02.fact80 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem fact273 : TopologyByExample.AnticompactSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact10 fact272 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact274 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  propLogic13 _ _ _ fact270 fact273 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp4)))
private theorem fact275 : ¬(DiscreteTopology (sp4)) :=
  have _h589 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic55 _ _ Shared02.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact276 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic22 _ _ _ fact270 fact275 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp4)))
private theorem fact277 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic9 _ _ fact276 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact278 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact279 : ¬(TopologyByExample.UniquelyHomogeneousSpace (WithDiscreteTopology ℝ)) :=
  propLogic32 _ _ _ Shared02.fact40 Shared02.fact41 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact280 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h599 : Nonempty TopologyByExample.Appert := condition264
  have _h600 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic117 _ _ _ _ _ Shared02.fact49 fact279 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact281 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic19 _ _ _ Shared02.fact22 fact53 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact282 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic15 _ _ _ fact270 fact275 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp4)))
private theorem fact283 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h607 : Nonempty TopologyByExample.Appert := condition264
  have _h608 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic86 _ _ _ Shared02.fact70 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact284 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact285 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h614 : Nonempty TopologyByExample.Appert := condition264
  propLogic55 _ _ Shared02.fact59 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact286 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic66 _ _ fact285 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact287 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact277 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact288 : T1Space (sp4) :=
  propLogic19 _ _ _ Shared02.fact4 Shared02.fact80 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact289 : T2Space (sp4) :=
  propLogic19 _ _ _ Shared02.fact3 Shared02.fact45 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact290 : ¬(CompactSpace (sp4)) :=
  have _h624 : Nonempty TopologyByExample.Appert := condition264
  have _h625 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic89 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact291 : ¬(PreconnectedSpace (sp4)) :=
  have _h628 : Nonempty TopologyByExample.Appert := condition264
  have _h629 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic89 _ _ _ Shared02.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact292 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h632 : Nonempty TopologyByExample.Appert := condition264
  have _h633 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic89 _ _ _ Shared02.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact293 : ¬(Finite (sp4)) :=
  have _h636 : Nonempty TopologyByExample.Appert := condition264
  have _h637 : Nonempty (WithDiscreteTopology ℝ) := condition46
  propLogic89 _ _ _ Shared02.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact294 : T0Space (sp4) :=
  propLogic19 _ _ _ Shared02.fact33 Shared02.fact78 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact295 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic102 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact296 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact297 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact298 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact299 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact300 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic15 _ _ _ Shared01.fact60 Shared01.fact63 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty ℕ := by
  have h655 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h655
  have h654 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h655
    exact (inferInstance))
  exact h654
private theorem fact302 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h656 : Nonempty ℕ := condition301
  have _h657 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition244
  propLogic134 _ _ _ _ _ Shared03.fact22 Shared03.fact28 fact0 fact300 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact303 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h660 : Nonempty ℕ := condition301
  have _h661 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact54 Shared01.fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact304 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact305 : ¬(PreconnectedSpace (sp7)) :=
  have _h667 : Nonempty ℕ := condition301
  have _h668 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition244
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact306 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic113 _ _ _ fact247 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact307 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact305 fact306 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact308 : ¬(DiscreteTopology (sp7)) :=
  propLogic113 _ _ _ Shared01.fact63 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact309 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact305 fact308 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact310 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact38 Shared01.fact66 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact311 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic105 _ _ _ Shared03.fact43 Shared01.fact69 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact312 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic106 _ _ _ Shared03.fact39 Shared01.fact68 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact313 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic113 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact314 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h686 : Nonempty ℕ := condition301
  have _h687 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact47 fact3 Shared03.fact54 Shared01.fact57 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact304 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact316 : T1Space (sp7) :=
  propLogic105 _ _ _ Shared03.fact50 Shared01.fact75 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact317 : T2Space (sp7) :=
  propLogic105 _ _ _ Shared03.fact49 Shared01.fact74 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact318 : ¬(CompactSpace (sp7)) :=
  propLogic104 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact319 : TopologicalSpace.MetrizableSpace (sp7) :=
  propLogic105 _ _ _ Shared03.fact41 Shared01.fact54 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact320 : ¬(Finite (sp7)) :=
  propLogic104 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact321 : T0Space (sp7) :=
  propLogic105 _ _ _ Shared03.fact48 Shared01.fact76 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact322 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic102 _ _ _ Shared00.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact323 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared00.fact72 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact324 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared00.fact69 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact325 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared00.fact53 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact326 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared00.fact71 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact327 : CompactSpace (sp5) :=
  propLogic105 _ _ _ Shared00.fact56 Shared01.fact53 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact328 : T2Space (sp5) :=
  propLogic105 _ _ _ Shared00.fact59 Shared01.fact74 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact329 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic14 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (ℕ → Bool) := by
  have h720 : Nonempty (ℕ → Bool) := inferInstance
  exact h720
private theorem fact331 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h721 : Nonempty (ℕ → Bool) := condition330
  have _h722 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact95 Shared01.fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact332 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact331 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact333 : ¬(PreconnectedSpace (sp5)) :=
  have _h728 : Nonempty (ℕ → Bool) := condition330
  have _h729 : Nonempty TopologyByExample.DyadicSolenoid.Space := condition244
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact334 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic113 _ _ _ fact247 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact335 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact333 fact334 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact336 : ¬(DiscreteTopology (sp5)) :=
  propLogic104 _ _ _ Shared00.fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact337 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact333 fact336 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact338 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic80 _ _ _ Shared00.fact73 Shared01.fact66 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact339 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic105 _ _ _ Shared00.fact82 Shared01.fact69 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact340 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic106 _ _ _ Shared00.fact75 Shared01.fact68 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact341 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic113 _ _ _ fact2 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact342 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h747 : Nonempty (ℕ → Bool) := condition330
  have _h748 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition241
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact90 fact3 Shared00.fact95 Shared01.fact57 fact5 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact343 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact332 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact344 : T1Space (sp5) :=
  propLogic105 _ _ _ Shared00.fact92 Shared01.fact75 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact345 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic105 _ _ _ Shared00.fact81 Shared01.fact54 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact346 : ¬(Finite (sp5)) :=
  propLogic104 _ _ _ Shared00.fact70 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact347 : T0Space (sp5) :=
  propLogic105 _ _ _ Shared00.fact50 Shared01.fact76 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨Shared01.fact72, Shared01.fact65, Shared01.fact61, Shared01.fact51, Shared01.fact50, fact0, Shared01.fact60, Shared01.fact49, fact1, Shared01.fact78, Shared01.fact66, Shared01.fact69, Shared01.fact68, fact2, fact5, Shared01.fact48, Shared01.fact75, Shared01.fact74, Shared01.fact53, Shared01.fact57, Shared01.fact54, Shared01.fact63, Shared01.fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false Shared01.fact72) (dec_false Shared01.fact65) (dec_false Shared01.fact61) (dec_false Shared01.fact51) (dec_false Shared01.fact50) (dec_true fact0) (dec_true Shared01.fact60) (dec_true Shared01.fact49) (dec_false fact1) (dec_false Shared01.fact78) (dec_true Shared01.fact66) (dec_true Shared01.fact69) (dec_false Shared01.fact68) (dec_false fact2) (dec_false fact5) (dec_true Shared01.fact48) (dec_true Shared01.fact75) (dec_true Shared01.fact74) (dec_true Shared01.fact53) (dec_true Shared01.fact57) (dec_true Shared01.fact54) (dec_false Shared01.fact63) (dec_false Shared01.fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, Shared01.fact76, realises21⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared03.fact109, Shared03.fact99, Shared03.fact100, Shared03.fact87, Shared03.fact117, Shared03.fact94, Shared03.fact104, Shared03.fact91, Shared03.fact113, fact6, Shared03.fact102, Shared03.fact108, Shared03.fact103, Shared03.fact107, Shared03.fact98, Shared03.fact88, Shared03.fact116, Shared03.fact115, Shared03.fact92, Shared03.fact97, Shared03.fact106, Shared03.fact93, Shared03.fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared03.fact109) (dec_true Shared03.fact99) (dec_true Shared03.fact100) (dec_true Shared03.fact87) (dec_true Shared03.fact117) (dec_true Shared03.fact94) (dec_true Shared03.fact104) (dec_true Shared03.fact91) (dec_true Shared03.fact113) (dec_true fact6) (dec_true Shared03.fact102) (dec_true Shared03.fact108) (dec_false Shared03.fact103) (dec_true Shared03.fact107) (dec_true Shared03.fact98) (dec_true Shared03.fact88) (dec_true Shared03.fact116) (dec_true Shared03.fact115) (dec_true Shared03.fact92) (dec_false Shared03.fact97) (dec_true Shared03.fact106) (dec_true Shared03.fact93) (dec_true Shared03.fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact114, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact7, fact8, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact24, fact20, fact27, fact26, fact29, fact31, fact33, fact23, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact7) (dec_true fact8) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_true fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_false fact21) (dec_true fact22) (dec_true fact24) (dec_false fact20) (dec_true fact27) (dec_true fact26) (dec_true fact29) (dec_true fact31) (dec_true fact33) (dec_true fact23) (dec_true fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact34, realises55⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact37, fact40, fact41, fact42, fact44, fact45, fact47, fact50, fact51, fact52, fact54, fact55, fact56, fact57, fact59, fact61, fact49, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact37) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_true fact45) (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_true fact59) (dec_false fact61) (dec_false fact49) (dec_false fact62) (dec_true fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact48, realises61⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact68, fact71, fact72, fact73, fact74, fact75, fact76, fact79, fact83, fact85, fact86, fact87, fact88, fact89, fact90, fact92, fact78, fact93, fact94, fact81, fact95, fact84, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact68) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact79) (dec_false fact83) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact92) (dec_false fact78) (dec_false fact93) (dec_true fact94) (dec_false fact81) (dec_false fact95) (dec_false fact84) (dec_true fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact77, realises67⟩
-- 00000000000010100000000: sum(excluded-point-uncountable, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact97, fact98, fact99, fact100, fact101, fact102, fact108, fact117, fact127, fact129, fact130, fact131, fact133, fact134, fact138, fact144, fact116, fact145, fact146, fact119, fact149, fact128, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (20480 : Nat).testBit i.val) :=
  Core.mk_realises 20480 (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact108) (dec_false fact117) (dec_false fact127) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact133) (dec_false fact134) (dec_true fact138) (dec_false fact144) (dec_false fact116) (dec_false fact145) (dec_false fact146) (dec_false fact119) (dec_false fact149) (dec_false fact128) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact111, realises89⟩
-- 00000011101100111100100: product(baire-metric-c, erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) := ⟨fact153, fact154, fact155, fact156, fact157, fact160, fact164, fact165, fact168, fact169, fact171, fact173, fact174, fact177, fact179, fact181, fact183, fact184, fact185, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)) = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  Core.mk_realises 1297856 (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_true fact164) (dec_true fact165) (dec_true fact168) (dec_false fact169) (dec_true fact171) (dec_true fact173) (dec_false fact174) (dec_false fact177) (dec_true fact179) (dec_true fact181) (dec_true fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)), inferInstance, fact191, realises121⟩
-- 00000100001010101010000: sum(cofinite-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact192, fact193, fact194, fact195, fact196, fact199, fact200, fact201, fact205, fact207, fact208, fact209, fact210, fact211, fact213, fact215, fact216, fact217, fact218, fact203, fact219, fact206, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (349216 : Nat).testBit i.val) :=
  Core.mk_realises 349216 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact205) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_true fact213) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_true fact218) (dec_false fact203) (dec_false fact219) (dec_false fact206) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (349216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact221, realises151⟩
-- 00000100001010101110000: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space)) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) := ⟨Shared03.fact144, Shared03.fact138, Shared03.fact135, Shared03.fact128, Shared03.fact148, Shared03.fact131, fact222, fact223, fact224, fact225, Shared03.fact134, Shared03.fact141, Shared03.fact139, Shared03.fact146, fact226, fact228, Shared03.fact124, Shared03.fact123, Shared03.fact130, fact233, Shared03.fact140, Shared03.fact136, Shared03.fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (480288 : Nat).testBit i.val) :=
  Core.mk_realises 480288 (dec_false Shared03.fact144) (dec_false Shared03.fact138) (dec_false Shared03.fact135) (dec_false Shared03.fact128) (dec_false Shared03.fact148) (dec_true Shared03.fact131) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true Shared03.fact134) (dec_false Shared03.fact141) (dec_true Shared03.fact139) (dec_false Shared03.fact146) (dec_true fact226) (dec_false fact228) (dec_true Shared03.fact124) (dec_true Shared03.fact123) (dec_true Shared03.fact130) (dec_false fact233) (dec_false Shared03.fact140) (dec_false Shared03.fact136) (dec_false Shared03.fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (480288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, Shared03.fact147, realises154⟩
-- 00000000001100001100100: sum(baire-space, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact242, fact243, fact249, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact245, fact261, fact250, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  Core.mk_realises 1248256 (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact243) (dec_false fact249) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact245) (dec_true fact261) (dec_false fact250) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact263, realises183⟩
-- 00000100001000101100000: product(appert-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) := ⟨fact265, fact266, fact267, fact268, fact269, fact274, fact276, fact277, fact278, fact280, fact281, fact282, fact283, fact284, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact275, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)) = (fun i ↦ (214048 : Nat).testBit i.val) :=
  Core.mk_realises 214048 (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact275) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)), inferInstance, fact294, realises188⟩
-- 00000100001100001100100: sum(discrete-naturals, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact295, fact296, fact297, fact298, fact299, fact302, fact303, fact304, fact307, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact305, fact319, fact308, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  Core.mk_realises 1248288 (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact307) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact305) (dec_true fact319) (dec_false fact308) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact321, realises189⟩
-- 00000100001100001110100: sum(cantor-set, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨fact322, fact323, fact324, fact325, fact326, fact329, fact331, fact332, fact335, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact328, fact327, fact333, fact345, fact336, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  Core.mk_realises 1510432 (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact329) (dec_false fact331) (dec_false fact332) (dec_false fact335) (dec_false fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact328) (dec_true fact327) (dec_false fact333) (dec_true fact345) (dec_false fact336) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact347, realises190⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
