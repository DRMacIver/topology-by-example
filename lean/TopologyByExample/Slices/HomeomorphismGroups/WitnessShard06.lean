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
public import TopologyByExample.Spaces.BaireMetricC
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DyadicSolenoid
import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
private noncomputable abbrev sp1 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
private noncomputable abbrev sp3 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp4 := (ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp7 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private theorem fact0 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic13 _ _ fact0 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic13 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic34 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact10 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact12 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic28 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic85 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic14 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact21 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic15 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact23 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact24 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic163 _ _ _ _ _ fact23 fact10 fact12 fact16 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic29 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact27 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact28 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact29 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact30 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic29 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact31 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic164 _ _ _ _ _ _ fact26 fact28 fact23 fact30 fact31 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact33 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic14 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic13 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact35 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact36 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic14 _ _ fact33 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic48 _ _ _ Shared03.fact50 Shared02.fact49 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact38 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact39 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact40 : Subsingleton Empty := inferInstance
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic14 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact45 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact46 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact47 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact48 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic14 _ _ fact45 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact50 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact51 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic34 _ _ _ fact40 fact51 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact53 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact54 : DiscreteTopology Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact55 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic14 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact56 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact57 : T2Space Empty :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact58 : T1Space Empty :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact59 : Finite Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact60 : CompactSpace Empty :=
  propLogic14 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact61 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact62 : PreconnectedSpace Empty :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact63 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact64 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Empty)))
private theorem fact65 : T0Space Empty :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ Shared03.fact141 Shared03.fact142 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic31 _ _ fact67 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ Shared03.fact141 Shared03.fact142 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ fact70 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ fact69 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact73 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ fact66 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic60 _ _ _ Shared03.fact141 Shared03.fact142 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic31 _ _ fact74 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact76 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic165 _ _ Shared03.fact141 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (WithDiscreteTopology ℝ) := by
  have h119 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h119
  have h120 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h120
  have h118 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    let h_infinite := h120
    exact (inferInstance))
  exact h118
private theorem fact78 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h121 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact79 : T0Space (sp6) :=
  propLogic33 _ _ Shared03.fact154 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact80 : ¬(T1Space (sp6)) :=
  have _h127 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact82 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact83 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ Shared03.fact149 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic33 _ _ fact84 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h139 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic31 _ _ Shared03.fact153 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic9 _ _ fact89 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp6)) (h1 := h1))
private theorem fact91 : ¬(CompletelyRegularSpace (sp6)) :=
  have _h151 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact93 : ¬(T2Space (sp6)) :=
  have _h155 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact94 : CompactSpace (sp6) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact95 : PreconnectedSpace (sp6) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h162 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(DiscreteTopology (sp6)) :=
  have _h165 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(Finite (sp6)) :=
  propLogic31 _ _ Shared03.fact142 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact99 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic102 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nontrivial TopologyByExample.FourPointCrown := by
  have h172 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty Bool := by
  have h175 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h175
  have h174 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h175
    exact (inferInstance))
  exact h174
private theorem fact102 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h173 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h176 : Nonempty Bool := condition101
  propLogic166 _ _ _ _ _ Shared03.fact169 Shared03.fact76 Shared03.fact170 Shared02.fact61 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact103 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h179 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h180 : Nonempty Bool := condition101
  propLogic166 _ _ _ _ _ Shared03.fact169 Shared03.fact76 Shared03.fact171 Shared02.fact62 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact104 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h183 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h184 : Nonempty Bool := condition101
  propLogic103 _ _ _ _ _ Shared03.fact169 Shared03.fact76 Shared03.fact160 Shared02.fact49 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact105 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h187 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h188 : Nonempty Bool := condition101
  propLogic166 _ _ _ _ _ Shared03.fact169 Shared03.fact76 Shared03.fact181 Shared02.fact79 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact106 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h191 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h192 : Nonempty Bool := condition101
  propLogic103 _ _ _ _ _ Shared03.fact169 Shared03.fact76 Shared03.fact163 Shared02.fact56 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h195 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h196 : Nonempty Bool := condition101
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared03.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact108 : T0Space (sp7) :=
  propLogic95 _ _ _ Shared03.fact164 Shared03.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact109 : ¬(T1Space (sp7)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty TopologyByExample.FourPointCrown := by
  have h206 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h206
private theorem fact112 : ¬(PreconnectedSpace (sp7)) :=
  have _h207 : Nonempty TopologyByExample.FourPointCrown := condition111
  have _h208 : Nonempty Bool := condition101
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact113 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact112 fact113 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact115 : ¬(DiscreteTopology (sp7)) :=
  propLogic94 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact112 fact115 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact117 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic38 _ _ _ Shared03.fact175 Shared02.fact64 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic106 _ _ _ Shared03.fact176 Shared03.fact57 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact120 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic167 _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact68 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact122 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact122 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact124 : ¬(T2Space (sp7)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact125 : CompactSpace (sp7) :=
  propLogic95 _ _ _ Shared03.fact162 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact127 : Finite (sp7) :=
  propLogic95 _ _ _ Shared03.fact161 Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact128 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ Shared02.fact86 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact129 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact128 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact130 : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic42 _ _ _ Shared02.fact91 fact129 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact131 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ Shared02.fact91 Shared02.fact87 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact132 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact131 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact133 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic24 _ _ _ _ Shared02.fact89 Shared02.fact96 fact129 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact134 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ Shared02.fact85 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact135 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic29 _ _ _ Shared02.fact95 fact134 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact136 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic35 _ _ _ _ fact135 Shared02.fact89 fact129 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact137 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogic28 _ _ _ Shared02.fact85 Shared02.fact95 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact138 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic69 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ Shared02.fact89 fact138 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact140 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact139 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact141 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact142 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact143 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic69 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact144 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact145 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact146 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space :=
  propLogic9 _ _ Shared02.fact93 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
private theorem fact147 : ¬(Subsingleton TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact148 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space) :=
  propLogic45 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact149 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact150 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact151 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic68 _ _ _ _ fact150 Shared02.fact95 Shared02.fact89 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact128 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact153 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic53 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic8 _ _ _ Shared02.fact98 Shared02.fact116 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp2)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact156 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact157 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact158 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ Shared02.fact122 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact159 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic9 _ _ Shared02.fact120 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact160 : ¬(Subsingleton (sp2)) :=
  propLogic7 _ _ Shared02.fact116 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic45 _ _ _ Shared02.fact118 fact160 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (sp2)))
private theorem fact162 : T25Space (sp2) :=
  propLogic48 _ _ _ Shared02.fact103 Shared02.fact101 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (sp2)))
private theorem fact163 : T2Space (sp2) :=
  propLogic14 _ _ fact162 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (sp2)))
private theorem fact164 : ¬(PreirreducibleSpace (sp2)) :=
  propLogic7 _ _ Shared02.fact115 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (sp2)))
private theorem fact165 : ¬(IndiscreteTopology (sp2)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (sp2)))
private theorem fact166 : ¬(PreconnectedSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact99 fact165 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h316 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty TopologyByExample.ErdosSpace := by
  have h318 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h318
private theorem fact169 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h317 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h319 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h322 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h323 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h326 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h327 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h330 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h331 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h334 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h335 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact174 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact175 : T2Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact176 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h340 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic154 _ _ _ _ Shared00.fact11 fact175 Shared00.fact18 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact177 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
private theorem fact178 : TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact179 : TopologyByExample.HomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact180 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact15 fact179 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact181 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact4 fact178 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact182 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact183 : TotallySeparatedSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact51 fact182 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact184 : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) :=
  propLogic19 _ _ _ fact183 fact180 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp4)))
private theorem fact185 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h355 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h356 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic155 _ _ _ _ _ Shared00.fact15 Shared00.fact52 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact186 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic14 _ _ fact179 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact187 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact34 fact186 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact188 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact189 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact40 fact188 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact190 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h367 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h368 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic92 _ _ _ Shared00.fact36 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact191 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem fact192 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h372 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h373 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic105 _ _ _ fact191 («conditional_rule.product-zero-dimensional» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact193 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic45 _ _ _ fact183 fact192 (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X := (sp4)))
private theorem fact194 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h378 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic25 _ _ Shared00.fact25 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact195 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact194 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact196 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → WithDiscreteTopology ℝ) :=
  propLogic116 _ _ Shared03.fact139 («conditional_rule.countable-power-admits-compatible-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact197 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic38 _ _ _ fact196 fact177 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact198 : T1Space TopologyByExample.ErdosSpace :=
  propLogic14 _ _ fact175 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact199 : T1Space (sp4) :=
  propLogic38 _ _ _ Shared00.fact46 fact198 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact200 : T2Space (sp4) :=
  propLogic38 _ _ _ Shared00.fact11 fact175 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact201 : ¬(CompactSpace (sp4)) :=
  have _h392 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h393 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact202 : ¬(PreconnectedSpace (sp4)) :=
  have _h396 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h397 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic94 _ _ _ Shared00.fact21 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact203 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact39 fact174 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact204 : ¬(DiscreteTopology (sp4)) :=
  have _h402 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic25 _ _ Shared00.fact28 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact205 : ¬(Finite (sp4)) :=
  have _h405 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition167
  have _h406 : Nonempty TopologyByExample.ErdosSpace := condition168
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact206 : T0Space TopologyByExample.ErdosSpace :=
  propLogic14 _ _ fact198 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact207 : T0Space (sp4) :=
  propLogic38 _ _ _ Shared00.fact44 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact208 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact209 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact210 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact211 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact212 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact213 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic36 _ _ _ Shared02.fact89 Shared02.fact96 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nontrivial (CofiniteTopology ℕ) := by
  have h426 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h426
  have h425 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h426
    exact (inferInstance))
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h428 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h428
private theorem fact216 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h427 : Nontrivial (CofiniteTopology ℕ) := condition214
  have _h429 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic98 _ _ _ _ _ Shared01.fact112 fact213 Shared01.fact105 fact137 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact217 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h432 : Nontrivial (CofiniteTopology ℕ) := condition214
  have _h433 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact213 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact218 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact217 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty (CofiniteTopology ℕ) := by
  have h440 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h440
  have h439 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h440
    exact (inferInstance))
  exact h439
private theorem fact220 : ¬(PreconnectedSpace (sp5)) :=
  have _h441 : Nonempty (CofiniteTopology ℕ) := condition219
  have _h442 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact221 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact222 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact220 fact221 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact223 : ¬(DiscreteTopology (sp5)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact224 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact220 fact223 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact225 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic29 _ _ _ Shared01.fact117 Shared02.fact91 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact226 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic84 _ _ _ fact143 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact227 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h456 : Nontrivial (CofiniteTopology ℕ) := condition214
  have _h457 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic100 _ _ _ _ Shared01.fact112 fact213 fact144 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact228 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact229 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic84 _ _ _ Shared02.fact93 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact230 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ fact229 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact231 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact231 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact233 : T1Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact99 Shared02.fact96 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact234 : ¬(T2Space (sp5)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact235 : CompactSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact104 Shared02.fact85 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact237 : ¬(Finite (sp5)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact238 : T0Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact100 Shared02.fact94 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic80 _ _ _ Shared01.fact179 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact240 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact170 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact169 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact242 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact161 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact243 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h493 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h493
  have h494 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h493
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h494
  have h492 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h493
    let h_infinite := h494
    exact (inferInstance))
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h496 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h496
private theorem fact246 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h495 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition244
  have _h497 : Nonempty TopologyByExample.OpenRigidDendrite := condition245
  propLogic123 _ _ _ _ _ Shared01.fact159 Shared01.fact166 Shared00.fact189 Shared00.fact209 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h501 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h501
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h500 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition244
  have _h502 : Nontrivial TopologyByExample.OpenRigidDendrite := condition247
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact188 Shared00.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact250 : ¬(PreconnectedSpace (sp1)) :=
  have _h508 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition244
  have _h509 : Nonempty TopologyByExample.OpenRigidDendrite := condition245
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic84 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact252 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact250 fact251 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact253 : ¬(DiscreteTopology (sp1)) :=
  propLogic84 _ _ _ Shared00.fact207 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact254 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact250 fact253 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact255 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h519 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition244
  have _h520 : Nonempty TopologyByExample.OpenRigidDendrite := condition245
  propLogic168 _ _ _ _ Shared01.fact159 Shared00.fact209 Shared00.fact208 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact256 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic84 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact257 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h525 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition244
  have _h526 : Nonempty TopologyByExample.OpenRigidDendrite := condition245
  propLogic97 _ _ _ _ Shared01.fact159 Shared00.fact210 Shared00.fact209 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact258 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact259 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact259 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact249 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact262 : T1Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact184 Shared00.fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact263 : T2Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact183 Shared00.fact193 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact264 : ¬(CompactSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact265 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic89 _ _ _ Shared01.fact176 Shared00.fact211 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact266 : ¬(Finite (sp1)) :=
  propLogic86 _ _ _ Shared01.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact267 : T0Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact182 Shared00.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic81 _ _ _ Shared00.fact153 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact269 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact150 («conditional_rule.sum-finite-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact270 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact146 («conditional_rule.sum-countable-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact271 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact272 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact155 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact273 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact141 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact274 : TopologyByExample.UltraconnectedSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact275 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic14 _ _ fact274 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (sp6)))
private theorem fact276 : PreconnectedSpace (sp6) :=
  propLogic14 _ _ fact275 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nontrivial (sp6) := by
  have h566 : Nontrivial (sp6) := inferInstance
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition278 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h568 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h568
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h567 : Nontrivial (sp6) := condition277
  have _h569 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition278
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ fact276 Shared00.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact280 : TopologyByExample.DSpace (sp6) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
private theorem fact281 : T0Space (sp6) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (sp6)))
private theorem fact282 : T0Space (sp0) :=
  propLogic89 _ _ _ fact281 Shared00.fact154 («conditional_rule.sum-t0» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact283 : AlexandrovDiscrete (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact284 : TopologyByExample.AlmostDiscreteSpace (sp6) :=
  have h581 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h581
  have h582 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h581
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h582
  have h583 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h581
    let h_nontrivial := h582
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h583
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h581
    let h_nontrivial := h582
    let h_nonempty := h583
    exact (inferInstance))
private theorem fact285 : ¬(DiscreteTopology (sp6)) :=
  propLogic69 _ _ fact284 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (sp6)))
private theorem fact286 : ¬(T1Space (sp6)) :=
  propLogic60 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp6)))
private theorem fact287 : ¬(T1Space (sp0)) :=
  propLogic86 _ _ _ fact286 («conditional_rule.sum-t1» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact282 fact287 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty (sp6) := by
  have h590 : Nonempty (sp6) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h590
private theorem fact290 : ¬(PreconnectedSpace (sp0)) :=
  have _h591 : Nonempty (sp6) := condition289
  have _h592 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition278
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact291 : CompactSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact292 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp6)))
private theorem fact293 : FirstCountableTopology (sp6) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp6)))
private theorem fact294 : ¬(Countable (sp6)) :=
  have h603 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h603
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h603
    exact (not_countable))
private theorem fact295 : ¬(T2Space (sp6)) :=
  propLogic169 _ _ _ _ _ fact291 fact292 fact293 fact294 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp6)))
private theorem fact296 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp6)))
private theorem fact297 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic86 _ _ _ fact296 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact298 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact290 fact297 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact299 : ¬(DiscreteTopology (sp0)) :=
  propLogic84 _ _ _ Shared00.fact147 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact300 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact290 fact299 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact301 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h613 : Nontrivial (sp6) := condition277
  have _h614 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition278
  propLogic108 _ _ _ _ fact276 Shared00.fact156 Shared00.fact151 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact302 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic84 _ _ _ Shared00.fact152 («conditional_rule.sum-open-orbits» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact303 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (sp6)))
private theorem fact304 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h621 : Nontrivial (sp6) := condition277
  have _h622 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition278
  propLogic100 _ _ _ _ fact276 Shared00.fact156 fact303 («conditional_rule.sum-ctd-hfpp-left» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact305 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact306 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ fact284 fact294 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (sp6)) (h2 := h2))
private theorem fact307 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact308 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic86 _ _ _ fact307 («conditional_rule.sum-separable» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact309 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact308 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact310 : TopologyByExample.StronglyConnectedSpace (sp6) :=
  propLogic14 _ _ fact274 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (sp6)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
private theorem fact312 : ¬(IndiscreteTopology (sp6)) :=
  propLogic13 _ _ fact311 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp6)))
private theorem fact313 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic62 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (sp6)))
private theorem fact314 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic86 _ _ _ fact313 («conditional_rule.sum-completely-regular» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact314 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact316 : ¬(T2Space (sp0)) :=
  propLogic86 _ _ _ fact295 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact317 : ¬(CompactSpace (sp0)) :=
  propLogic84 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact318 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ _ Shared00.fact142 Shared00.fact133 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic84 _ _ _ fact318 («conditional_rule.sum-metrizable» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact320 : ¬(Finite (sp0)) :=
  propLogic84 _ _ _ Shared00.fact134 («conditional_rule.sum-finite» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact321 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic102 _ _ _ fact130 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact322 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ fact132 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact323 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ fact131 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact324 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ fact133 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact325 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ fact136 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact326 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h665 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h666 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic103 _ _ _ _ _ Shared03.fact169 fact213 Shared03.fact163 fact137 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h669 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h670 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact213 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact328 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact164 Shared02.fact94 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact329 : ¬(T1Space (sp3)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact331 : ¬(PreconnectedSpace (sp3)) :=
  have _h680 : Nonempty TopologyByExample.FourPointCrown := condition111
  have _h681 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact332 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact333 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact331 fact332 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact334 : ¬(DiscreteTopology (sp3)) :=
  propLogic105 _ _ _ fact138 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact335 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact331 fact334 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact336 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact175 Shared02.fact91 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact337 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic105 _ _ _ fact143 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact338 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h695 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h696 : Nonempty TopologyByExample.FortTwoToC.Space := condition215
  propLogic100 _ _ _ _ Shared03.fact169 fact213 fact144 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact339 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact340 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact93 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact341 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact340 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact342 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact343 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact342 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact344 : ¬(T2Space (sp3)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact345 : CompactSpace (sp3) :=
  propLogic95 _ _ _ Shared03.fact162 Shared02.fact85 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact346 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact92 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact347 : ¬(Finite (sp3)) :=
  propLogic105 _ _ _ fact129 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨fact2, fact1, fact8, fact9, fact0, fact13, fact5, fact4, fact16, fact17, fact18, fact19, fact22, fact24, fact32, fact3, fact33, fact12, fact10, fact23, fact11, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false fact2) (dec_false fact1) (dec_false fact8) (dec_false fact9) (dec_false fact0) (dec_true fact13) (dec_true fact5) (dec_true fact4) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact22) (dec_false fact24) (dec_false fact32) (dec_true fact3) (dec_true fact33) (dec_true fact12) (dec_true fact10) (dec_true fact23) (dec_true fact11) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, fact36, realises21⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared02.fact71, Shared02.fact61, Shared02.fact62, Shared02.fact49, Shared02.fact79, Shared02.fact56, Shared03.fact50, Shared03.fact49, Shared02.fact75, fact37, Shared02.fact64, Shared02.fact70, Shared03.fact57, Shared02.fact69, Shared03.fact75, Shared03.fact48, Shared03.fact72, Shared03.fact71, Shared03.fact43, Shared02.fact59, Shared03.fact62, Shared03.fact35, Shared03.fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared02.fact71) (dec_true Shared02.fact61) (dec_true Shared02.fact62) (dec_true Shared02.fact49) (dec_true Shared02.fact79) (dec_true Shared02.fact56) (dec_true Shared03.fact50) (dec_true Shared03.fact49) (dec_true Shared02.fact75) (dec_true fact37) (dec_true Shared02.fact64) (dec_true Shared02.fact70) (dec_false Shared03.fact57) (dec_true Shared02.fact69) (dec_true Shared03.fact75) (dec_true Shared03.fact48) (dec_true Shared03.fact72) (dec_true Shared03.fact71) (dec_true Shared03.fact43) (dec_false Shared02.fact59) (dec_true Shared03.fact62) (dec_true Shared03.fact35) (dec_true Shared03.fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact37, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact38, fact39, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact52, fact53, fact55, fact51, fact58, fact57, fact60, fact62, fact64, fact54, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact38) (dec_true fact39) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_false fact52) (dec_true fact53) (dec_true fact55) (dec_false fact51) (dec_true fact58) (dec_true fact57) (dec_true fact60) (dec_true fact62) (dec_true fact64) (dec_true fact54) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact65, realises55⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact68, fact71, fact72, fact73, fact75, fact76, fact78, fact81, fact82, fact83, fact85, fact86, fact87, fact88, fact90, fact92, fact80, fact93, fact94, fact95, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact68) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_true fact76) (dec_false fact78) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_true fact90) (dec_false fact92) (dec_false fact80) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact79, realises61⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact99, fact102, fact103, fact104, fact105, fact106, fact107, fact110, fact114, fact116, fact117, fact118, fact119, fact120, fact121, fact123, fact109, fact124, fact125, fact112, fact126, fact115, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact99) (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact110) (dec_false fact114) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_false fact109) (dec_false fact124) (dec_true fact125) (dec_false fact112) (dec_false fact126) (dec_false fact115) (dec_true fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact108, realises67⟩
-- 00000100001010101110000: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space)) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) := ⟨fact130, fact132, fact131, fact133, fact136, fact137, fact139, fact140, fact141, fact142, Shared02.fact91, fact143, fact144, fact145, fact146, fact148, Shared02.fact96, Shared02.fact95, Shared02.fact85, fact153, Shared02.fact92, fact138, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (480288 : Nat).testBit i.val) :=
  Core.mk_realises 480288 (dec_false fact130) (dec_false fact132) (dec_false fact131) (dec_false fact133) (dec_false fact136) (dec_true fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true Shared02.fact91) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_false fact148) (dec_true Shared02.fact96) (dec_true Shared02.fact95) (dec_true Shared02.fact85) (dec_false fact153) (dec_false Shared02.fact92) (dec_false fact138) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (480288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, Shared02.fact94, realises86⟩
-- 00000100001010101100000: fortissimo-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (T2Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(PreconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) := ⟨Shared02.fact123, Shared02.fact117, Shared02.fact114, Shared02.fact107, Shared02.fact124, Shared02.fact111, fact154, fact155, fact156, fact157, Shared02.fact113, Shared02.fact122, Shared02.fact118, fact158, fact159, fact161, Shared02.fact104, fact163, Shared02.fact110, fact166, Shared02.fact121, Shared02.fact116, Shared02.fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (fun i ↦ (218144 : Nat).testBit i.val) :=
  Core.mk_realises 218144 (dec_false Shared02.fact123) (dec_false Shared02.fact117) (dec_false Shared02.fact114) (dec_false Shared02.fact107) (dec_false Shared02.fact124) (dec_true Shared02.fact111) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true Shared02.fact113) (dec_false Shared02.fact122) (dec_true Shared02.fact118) (dec_false fact158) (dec_true fact159) (dec_false fact161) (dec_true Shared02.fact104) (dec_true fact163) (dec_false Shared02.fact110) (dec_false fact166) (dec_false Shared02.fact121) (dec_false Shared02.fact116) (dec_false Shared02.fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, Shared02.fact103, realises87⟩
-- 00000011101100111100100: product(baire-metric-c, erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) := ⟨fact169, fact170, fact171, fact172, fact173, fact176, fact180, fact181, fact184, fact185, fact187, fact189, fact190, fact193, fact195, fact197, fact199, fact200, fact201, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)) = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  Core.mk_realises 1297856 (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact176) (dec_true fact180) (dec_true fact181) (dec_true fact184) (dec_false fact185) (dec_true fact187) (dec_true fact189) (dec_false fact190) (dec_false fact193) (dec_true fact195) (dec_true fact197) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)), inferInstance, fact207, realises107⟩
-- 00000100001010101010000: sum(cofinite-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact208, fact209, fact210, fact211, fact212, fact216, fact217, fact218, fact222, fact224, fact225, fact226, fact227, fact228, fact230, fact232, fact233, fact234, fact235, fact220, fact236, fact223, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (349216 : Nat).testBit i.val) :=
  Core.mk_realises 349216 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact222) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_true fact230) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact220) (dec_false fact236) (dec_false fact223) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (349216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact238, realises141⟩
-- 00000100000010101100100: sum(discrete-ordinal-limit-successors, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact239, fact240, fact241, fact242, fact243, fact246, fact248, fact249, fact252, fact254, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact263, fact264, fact250, fact265, fact253, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  Core.mk_realises 1265696 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact246) (dec_false fact248) (dec_false fact249) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_true fact260) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_false fact264) (dec_false fact250) (dec_true fact265) (dec_false fact253) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact267, realises150⟩
-- 00000000000010100000000: sum(excluded-point-uncountable, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact279, fact288, fact298, fact300, fact301, fact302, fact304, fact305, fact309, fact315, fact287, fact316, fact317, fact290, fact319, fact299, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (20480 : Nat).testBit i.val) :=
  Core.mk_realises 20480 (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact279) (dec_false fact288) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact304) (dec_false fact305) (dec_true fact309) (dec_false fact315) (dec_false fact287) (dec_false fact316) (dec_false fact317) (dec_false fact290) (dec_false fact319) (dec_false fact299) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact282, realises154⟩
-- 00000100001010100010000: sum(four-point-crown, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact330, fact333, fact335, fact336, fact337, fact338, fact339, fact341, fact343, fact329, fact344, fact345, fact331, fact346, fact334, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (283680 : Nat).testBit i.val) :=
  Core.mk_realises 283680 (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact330) (dec_false fact333) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_true fact341) (dec_false fact343) (dec_false fact329) (dec_false fact344) (dec_true fact345) (dec_false fact331) (dec_false fact346) (dec_false fact334) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (283680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact328, realises166⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
