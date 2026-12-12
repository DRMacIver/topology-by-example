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
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic12 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic16 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact10 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact12 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic11 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic82 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact21 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic26 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact23 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact24 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic160 _ _ _ _ _ fact23 fact10 fact12 fact16 (fun _ _ _ _ ↦ «conditional_rule.compact-connected-t2-slh-implies-strongly-2-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact26 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic38 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact27 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact28 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact29 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact30 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic38 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact31 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic161 _ _ _ _ _ _ fact26 fact28 fact23 fact30 fact31 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact33 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact35 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact36 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic34 _ _ _ Shared01.fact54 Shared01.fact121 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact38 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact39 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact40 : Subsingleton Empty := inferInstance
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact45 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact46 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact47 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact48 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact50 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact51 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic12 _ _ _ fact40 fact51 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact53 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact54 : DiscreteTopology Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact55 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact56 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact57 : T2Space Empty :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact58 : T1Space Empty :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact59 : Finite Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact60 : CompactSpace Empty :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact61 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact62 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact63 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact64 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Empty)))
private theorem fact65 : T0Space Empty :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ Shared00.fact39 Shared00.fact40 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic74 _ _ fact67 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ Shared00.fact39 Shared00.fact40 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ fact70 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ fact69 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact73 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ fact66 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic51 _ _ _ Shared00.fact39 Shared00.fact40 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic74 _ _ fact74 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact76 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic162 _ _ Shared00.fact39 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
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
  propLogic141 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact79 : T0Space (sp6) :=
  propLogic60 _ _ Shared00.fact77 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact80 : ¬(T1Space (sp6)) :=
  have _h127 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic80 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact82 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp6)))
private theorem fact83 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ Shared00.fact48 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic60 _ _ fact84 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  have _h139 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic142 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic73 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic74 _ _ Shared00.fact58 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic22 _ _ fact89 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp6)) (h1 := h1))
private theorem fact91 : ¬(CompletelyRegularSpace (sp6)) :=
  have _h151 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic80 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact93 : ¬(T2Space (sp6)) :=
  have _h155 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic80 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact94 : CompactSpace (sp6) :=
  propLogic73 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact95 : PreconnectedSpace (sp6) :=
  propLogic73 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h162 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic80 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(DiscreteTopology (sp6)) :=
  have _h165 : Nonempty (WithDiscreteTopology ℝ) := condition77
  propLogic80 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(Finite (sp6)) :=
  propLogic74 _ _ Shared00.fact40 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact99 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic100 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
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
  propLogic163 _ _ _ _ _ Shared01.fact157 Shared01.fact80 Shared01.fact158 Shared01.fact124 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact103 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h179 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h180 : Nonempty Bool := condition101
  propLogic163 _ _ _ _ _ Shared01.fact157 Shared01.fact80 Shared01.fact159 Shared01.fact125 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact104 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h183 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h184 : Nonempty Bool := condition101
  propLogic101 _ _ _ _ _ Shared01.fact157 Shared01.fact80 Shared01.fact148 Shared01.fact121 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact105 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h187 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h188 : Nonempty Bool := condition101
  propLogic163 _ _ _ _ _ Shared01.fact157 Shared01.fact80 Shared01.fact169 Shared01.fact132 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact106 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h191 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h192 : Nonempty Bool := condition101
  propLogic101 _ _ _ _ _ Shared01.fact157 Shared01.fact80 Shared01.fact151 Shared01.fact122 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h195 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h196 : Nonempty Bool := condition101
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 Shared01.fact80 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact108 : T0Space (sp7) :=
  propLogic97 _ _ _ Shared01.fact152 Shared01.fact41 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact109 : ¬(T1Space (sp7)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic16 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty TopologyByExample.FourPointCrown := by
  have h206 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h206
private theorem fact112 : ¬(PreconnectedSpace (sp7)) :=
  have _h207 : Nonempty TopologyByExample.FourPointCrown := condition111
  have _h208 : Nonempty Bool := condition101
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact113 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic82 _ _ _ fact112 fact113 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact115 : ¬(DiscreteTopology (sp7)) :=
  propLogic96 _ _ _ Shared01.fact162 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact112 fact115 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact117 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic39 _ _ _ Shared01.fact163 Shared01.fact126 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic96 _ _ _ Shared01.fact165 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic105 _ _ _ Shared01.fact164 Shared01.fact61 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact120 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact121 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic164 _ _ _ _ _ _ _ Shared01.fact168 Shared01.fact72 Shared01.fact167 Shared01.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact122 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact124 : ¬(T2Space (sp7)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact125 : CompactSpace (sp7) :=
  propLogic97 _ _ _ Shared01.fact150 Shared01.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic96 _ _ _ Shared01.fact161 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact127 : Finite (sp7) :=
  propLogic97 _ _ _ Shared01.fact149 Shared01.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact128 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic78 _ _ _ Shared00.fact149 («conditional_rule.sum-not-rigid-clauses» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact129 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact146 («conditional_rule.sum-finite-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact130 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact142 («conditional_rule.sum-countable-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact131 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact131 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact132 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact151 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact133 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact137 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact134 : TopologyByExample.UltraconnectedSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact135 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (sp6)))
private theorem fact136 : PreconnectedSpace (sp6) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nontrivial (sp6) := by
  have h257 : Nontrivial (sp6) := inferInstance
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h259 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h259
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h258 : Nontrivial (sp6) := condition137
  have _h260 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition138
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ fact136 Shared00.fact152 («conditional_rule.sum-connected-td-symmetry» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact140 : TopologyByExample.DSpace (sp6) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
private theorem fact141 : T0Space (sp6) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (sp6)))
private theorem fact142 : T0Space (sp0) :=
  propLogic87 _ _ _ fact141 Shared00.fact150 («conditional_rule.sum-t0» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact143 : AlexandrovDiscrete (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact144 : TopologyByExample.AlmostDiscreteSpace (sp6) :=
  have h272 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h272
  have h273 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h272
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h273
  have h274 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h272
    let h_nontrivial := h273
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h274
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h272
    let h_nontrivial := h273
    let h_nonempty := h274
    exact (inferInstance))
private theorem fact145 : ¬(DiscreteTopology (sp6)) :=
  propLogic13 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (sp6)))
private theorem fact146 : ¬(T1Space (sp6)) :=
  propLogic51 _ _ _ fact143 fact145 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp6)))
private theorem fact147 : ¬(T1Space (sp0)) :=
  propLogic81 _ _ _ fact146 («conditional_rule.sum-t1» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact148 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact142 fact147 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty (sp6) := by
  have h281 : Nonempty (sp6) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h281
private theorem fact150 : ¬(PreconnectedSpace (sp0)) :=
  have _h282 : Nonempty (sp6) := condition149
  have _h283 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition138
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact151 : CompactSpace (sp6) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact152 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp6)))
private theorem fact153 : FirstCountableTopology (sp6) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp6)))
private theorem fact154 : ¬(Countable (sp6)) :=
  have h294 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h294
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h294
    exact (not_countable))
private theorem fact155 : ¬(T2Space (sp6)) :=
  propLogic165 _ _ _ _ _ fact151 fact152 fact153 fact154 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp6)))
private theorem fact156 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp6)))
private theorem fact157 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ fact156 («conditional_rule.sum-totally-separated» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact158 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact150 fact157 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact159 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ Shared00.fact143 («conditional_rule.sum-discrete» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact160 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact150 fact159 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact161 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h304 : Nontrivial (sp6) := condition137
  have _h305 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition138
  propLogic85 _ _ _ _ fact136 Shared00.fact152 Shared00.fact147 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact162 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact148 («conditional_rule.sum-open-orbits» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact163 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (sp6)))
private theorem fact164 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h312 : Nontrivial (sp6) := condition137
  have _h313 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition138
  propLogic86 _ _ _ _ fact136 Shared00.fact152 fact163 («conditional_rule.sum-ctd-hfpp-left» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact165 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact166 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact144 fact154 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (sp6)) (h2 := h2))
private theorem fact167 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)))
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic81 _ _ _ fact167 («conditional_rule.sum-separable» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact169 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact168 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact170 : TopologyByExample.StronglyConnectedSpace (sp6) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (sp6)))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp6)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
private theorem fact172 : ¬(IndiscreteTopology (sp6)) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp6)))
private theorem fact173 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic49 _ _ _ fact170 fact172 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (sp6)))
private theorem fact174 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic81 _ _ _ fact173 («conditional_rule.sum-completely-regular» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact176 : ¬(T2Space (sp0)) :=
  propLogic81 _ _ _ fact155 («conditional_rule.sum-t2» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact177 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact129 («conditional_rule.sum-compact» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic21 _ _ _ Shared00.fact138 Shared00.fact129 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic83 _ _ _ fact178 («conditional_rule.sum-metrizable» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact180 : ¬(Finite (sp0)) :=
  propLogic83 _ _ _ Shared00.fact130 («conditional_rule.sum-finite» (X := (sp6)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition181 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h346 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.ErdosSpace := by
  have h348 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h348
private theorem fact183 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h347 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h349 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact184 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h352 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h353 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact185 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h356 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h357 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact186 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h360 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h361 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact187 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h364 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h365 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact188 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact189 : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h370 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic149 _ _ _ _ Shared00.fact45 fact189 Shared00.fact52 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact191 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
private theorem fact192 : TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact193 : TopologyByExample.HomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact49 fact193 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact195 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact38 fact192 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact196 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact197 : TotallySeparatedSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact85 fact196 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact198 : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) :=
  propLogic7 _ _ _ fact197 fact194 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp4)))
private theorem fact199 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h385 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h386 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic150 _ _ _ _ _ Shared00.fact49 Shared00.fact86 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact201 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact68 fact200 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact202 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem fact203 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact74 fact202 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact204 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h397 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h398 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic94 _ _ _ Shared00.fact70 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact205 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem fact206 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h402 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h403 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic103 _ _ _ fact205 («conditional_rule.product-zero-dimensional» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact207 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic41 _ _ _ fact197 fact206 (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X := (sp4)))
private theorem fact208 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h408 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic72 _ _ Shared00.fact59 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact208 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact210 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → WithDiscreteTopology ℝ) :=
  propLogic125 _ _ Shared00.fact36 («conditional_rule.countable-power-admits-compatible-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact211 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic39 _ _ _ fact210 fact191 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact212 : T1Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact213 : T1Space (sp4) :=
  propLogic39 _ _ _ Shared00.fact80 fact212 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact214 : T2Space (sp4) :=
  propLogic39 _ _ _ Shared00.fact45 fact189 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact215 : ¬(CompactSpace (sp4)) :=
  have _h422 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h423 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact216 : ¬(PreconnectedSpace (sp4)) :=
  have _h426 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h427 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic96 _ _ _ Shared00.fact55 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact217 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact73 fact188 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact218 : ¬(DiscreteTopology (sp4)) :=
  have _h432 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic72 _ _ Shared00.fact62 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact219 : ¬(Finite (sp4)) :=
  have _h435 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition181
  have _h436 : Nonempty TopologyByExample.ErdosSpace := condition182
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact220 : T0Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact221 : T0Space (sp4) :=
  propLogic39 _ _ _ Shared00.fact78 fact220 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact222 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic88 _ _ _ Shared02.fact83 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact74 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact224 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact225 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact65 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact226 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h454 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h454
  have h455 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h454
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h455
  have h453 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h454
    let h_infinite := h455
    exact (inferInstance))
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition228 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h457 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h457
private theorem fact229 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h456 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  have _h458 : Nonempty TopologyByExample.OpenRigidDendrite := condition228
  propLogic124 _ _ _ _ _ Shared02.fact63 Shared02.fact70 Shared02.fact118 Shared02.fact137 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h462 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h462
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h461 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  have _h463 : Nontrivial TopologyByExample.OpenRigidDendrite := condition230
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact92 Shared02.fact121 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact233 : ¬(PreconnectedSpace (sp1)) :=
  have _h469 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  have _h470 : Nonempty TopologyByExample.OpenRigidDendrite := condition228
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact234 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact235 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact233 fact234 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact236 : ¬(DiscreteTopology (sp1)) :=
  propLogic83 _ _ _ Shared02.fact135 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact237 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact233 fact236 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact238 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h480 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  have _h481 : Nonempty TopologyByExample.OpenRigidDendrite := condition228
  propLogic166 _ _ _ _ Shared02.fact63 Shared02.fact137 Shared02.fact136 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact239 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact140 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact240 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h486 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  have _h487 : Nonempty TopologyByExample.OpenRigidDendrite := condition228
  propLogic99 _ _ _ _ Shared02.fact63 Shared02.fact138 Shared02.fact137 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact241 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact242 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact243 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact242 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact244 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact245 : T1Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact88 Shared03.fact281 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact246 : T2Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact87 Shared03.fact280 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact247 : ¬(CompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact248 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact80 Shared03.fact273 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact249 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ Shared02.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact250 : T0Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact86 Shared03.fact278 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ Shared01.fact137 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact252 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact253 : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic53 _ _ _ Shared01.fact142 fact252 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic100 _ _ _ fact253 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact255 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ Shared01.fact142 Shared01.fact138 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact256 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact257 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ fact256 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact258 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ fact255 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact259 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ _ Shared01.fact140 Shared01.fact147 fact252 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact260 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ fact259 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact261 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ Shared01.fact136 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact262 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic38 _ _ _ Shared01.fact146 fact261 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact263 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic14 _ _ _ _ fact262 Shared01.fact140 fact252 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact264 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ fact263 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact265 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic37 _ _ _ Shared01.fact140 Shared01.fact147 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact266 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogic11 _ _ _ Shared01.fact136 Shared01.fact146 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h543 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h543
private theorem fact268 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h542 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h544 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic101 _ _ _ _ _ Shared01.fact157 fact265 Shared01.fact151 fact266 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h547 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h548 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 fact265 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact270 : T0Space (sp3) :=
  propLogic97 _ _ _ Shared01.fact152 Shared01.fact145 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact271 : ¬(T1Space (sp3)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact272 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact273 : ¬(PreconnectedSpace (sp3)) :=
  have _h558 : Nonempty TopologyByExample.FourPointCrown := condition111
  have _h559 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact274 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact273 fact274 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact276 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ Shared01.fact133 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact277 : ¬(DiscreteTopology (sp3)) :=
  propLogic103 _ _ _ fact276 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact278 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact273 fact277 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact279 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic39 _ _ _ Shared01.fact163 Shared01.fact142 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact280 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ Shared01.fact133 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact281 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic103 _ _ _ fact280 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact282 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ Shared01.fact133 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact283 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h579 : Nontrivial TopologyByExample.FourPointCrown := condition100
  have _h580 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic86 _ _ _ _ Shared01.fact157 fact265 fact282 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact284 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact285 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic103 _ _ _ Shared01.fact144 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact286 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic22 _ _ fact285 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact287 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact288 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact289 : ¬(T2Space (sp3)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact290 : CompactSpace (sp3) :=
  propLogic97 _ _ _ Shared01.fact150 Shared01.fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact291 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic103 _ _ _ Shared01.fact143 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact292 : ¬(Finite (sp3)) :=
  propLogic103 _ _ _ fact252 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact294 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact295 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact296 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact297 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nontrivial (CofiniteTopology ℕ) := by
  have h612 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h612
  have h611 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h612
    exact (inferInstance))
  exact h611
private theorem fact299 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h613 : Nontrivial (CofiniteTopology ℕ) := condition298
  have _h614 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic106 _ _ _ _ _ Shared02.fact50 fact265 Shared02.fact43 fact266 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact300 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h617 : Nontrivial (CofiniteTopology ℕ) := condition298
  have _h618 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact265 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact301 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition302 : Nonempty (CofiniteTopology ℕ) := by
  have h625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h625
  have h624 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h625
    exact (inferInstance))
  exact h624
private theorem fact303 : ¬(PreconnectedSpace (sp5)) :=
  have _h626 : Nonempty (CofiniteTopology ℕ) := condition302
  have _h627 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact304 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact305 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact303 fact304 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact306 : ¬(DiscreteTopology (sp5)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact303 fact306 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact308 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic38 _ _ _ Shared02.fact55 Shared01.fact142 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact309 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic83 _ _ _ fact280 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact310 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h641 : Nontrivial (CofiniteTopology ℕ) := condition298
  have _h642 : Nonempty TopologyByExample.FortTwoToC.Space := condition267
  propLogic86 _ _ _ _ Shared02.fact50 fact265 fact282 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact311 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact144 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic22 _ _ fact312 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact314 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact314 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact316 : T1Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact37 Shared01.fact147 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact317 : ¬(T2Space (sp5)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact318 : CompactSpace (sp5) :=
  propLogic87 _ _ _ Shared02.fact42 Shared01.fact136 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact320 : ¬(Finite (sp5)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact321 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact38 Shared01.fact145 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact322 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic21 _ _ _ Shared03.fact169 Shared03.fact187 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp2)))
private theorem fact323 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact324 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact323 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact325 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact326 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ Shared03.fact193 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact327 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic22 _ _ Shared03.fact191 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact328 : ¬(Subsingleton (sp2)) :=
  propLogic4 _ _ Shared03.fact187 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic41 _ _ _ Shared03.fact189 fact328 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (sp2)))
private theorem fact330 : T25Space (sp2) :=
  propLogic34 _ _ _ Shared03.fact174 Shared03.fact172 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (sp2)))
private theorem fact331 : T2Space (sp2) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (sp2)))
private theorem fact332 : ¬(PreirreducibleSpace (sp2)) :=
  propLogic4 _ _ Shared03.fact186 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (sp2)))
private theorem fact333 : ¬(IndiscreteTopology (sp2)) :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (sp2)))
private theorem fact334 : ¬(PreconnectedSpace (sp2)) :=
  propLogic3 _ _ _ Shared03.fact170 fact333 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact335 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ Shared01.fact140 fact276 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact336 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact337 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact338 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact339 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact340 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ Shared01.fact144 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
private theorem fact341 : ¬(Subsingleton TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space) :=
  propLogic41 _ _ _ fact282 fact341 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact343 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact344 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact345 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic47 _ _ _ _ fact344 Shared01.fact146 Shared01.fact140 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact346 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact347 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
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
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared01.fact129, Shared01.fact124, Shared01.fact125, Shared01.fact121, Shared01.fact132, Shared01.fact122, Shared01.fact54, Shared01.fact53, Shared01.fact131, fact37, Shared01.fact126, Shared01.fact128, Shared01.fact61, Shared01.fact127, Shared01.fact79, Shared01.fact52, Shared01.fact76, Shared01.fact75, Shared01.fact47, Shared01.fact123, Shared01.fact66, Shared01.fact39, Shared01.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared01.fact129) (dec_true Shared01.fact124) (dec_true Shared01.fact125) (dec_true Shared01.fact121) (dec_true Shared01.fact132) (dec_true Shared01.fact122) (dec_true Shared01.fact54) (dec_true Shared01.fact53) (dec_true Shared01.fact131) (dec_true fact37) (dec_true Shared01.fact126) (dec_true Shared01.fact128) (dec_false Shared01.fact61) (dec_true Shared01.fact127) (dec_true Shared01.fact79) (dec_true Shared01.fact52) (dec_true Shared01.fact76) (dec_true Shared01.fact75) (dec_true Shared01.fact47) (dec_false Shared01.fact123) (dec_true Shared01.fact66) (dec_true Shared01.fact39) (dec_true Shared01.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared01.fact41, realises47⟩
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
-- 00000000000010100000000: sum(excluded-point-uncountable, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact139, fact148, fact158, fact160, fact161, fact162, fact164, fact165, fact169, fact175, fact147, fact176, fact177, fact150, fact179, fact159, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (20480 : Nat).testBit i.val) :=
  Core.mk_realises 20480 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact139) (dec_false fact148) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact164) (dec_false fact165) (dec_true fact169) (dec_false fact175) (dec_false fact147) (dec_false fact176) (dec_false fact177) (dec_false fact150) (dec_false fact179) (dec_false fact159) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact142, realises89⟩
-- 00000011101100111100100: product(baire-metric-c, erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) := ⟨fact183, fact184, fact185, fact186, fact187, fact190, fact194, fact195, fact198, fact199, fact201, fact203, fact204, fact207, fact209, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)) = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  Core.mk_realises 1297856 (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact190) (dec_true fact194) (dec_true fact195) (dec_true fact198) (dec_false fact199) (dec_true fact201) (dec_true fact203) (dec_false fact204) (dec_false fact207) (dec_true fact209) (dec_true fact211) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)), inferInstance, fact221, realises121⟩
-- 00000100000010101100100: sum(discrete-ordinal-limit-successors, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact222, fact223, fact224, fact225, fact226, fact229, fact231, fact232, fact235, fact237, fact238, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact233, fact248, fact236, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  Core.mk_realises 1265696 (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact229) (dec_false fact231) (dec_false fact232) (dec_false fact235) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_true fact243) (dec_false fact244) (dec_true fact245) (dec_true fact246) (dec_false fact247) (dec_false fact233) (dec_true fact248) (dec_false fact236) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact250, realises135⟩
-- 00000100001010100010000: sum(four-point-crown, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact254, fact257, fact258, fact260, fact264, fact268, fact269, fact272, fact275, fact278, fact279, fact281, fact283, fact284, fact286, fact288, fact271, fact289, fact290, fact273, fact291, fact277, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (283680 : Nat).testBit i.val) :=
  Core.mk_realises 283680 (dec_false fact254) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_false fact264) (dec_true fact268) (dec_false fact269) (dec_false fact272) (dec_false fact275) (dec_false fact278) (dec_true fact279) (dec_false fact281) (dec_true fact283) (dec_false fact284) (dec_true fact286) (dec_false fact288) (dec_false fact271) (dec_false fact289) (dec_true fact290) (dec_false fact273) (dec_false fact291) (dec_false fact277) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (283680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact270, realises149⟩
-- 00000100001010101010000: sum(cofinite-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact293, fact294, fact295, fact296, fact297, fact299, fact300, fact301, fact305, fact307, fact308, fact309, fact310, fact311, fact313, fact315, fact316, fact317, fact318, fact303, fact319, fact306, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (349216 : Nat).testBit i.val) :=
  Core.mk_realises 349216 (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact305) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_true fact313) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_true fact318) (dec_false fact303) (dec_false fact319) (dec_false fact306) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (349216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact321, realises151⟩
-- 00000100001010101100000: fortissimo-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (T2Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(PreconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) := ⟨Shared03.fact194, Shared03.fact188, Shared03.fact185, Shared03.fact178, Shared03.fact195, Shared03.fact182, fact322, fact323, fact324, fact325, Shared03.fact184, Shared03.fact193, Shared03.fact189, fact326, fact327, fact329, Shared03.fact175, fact331, Shared03.fact181, fact334, Shared03.fact192, Shared03.fact187, Shared03.fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (fun i ↦ (218144 : Nat).testBit i.val) :=
  Core.mk_realises 218144 (dec_false Shared03.fact194) (dec_false Shared03.fact188) (dec_false Shared03.fact185) (dec_false Shared03.fact178) (dec_false Shared03.fact195) (dec_true Shared03.fact182) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true Shared03.fact184) (dec_false Shared03.fact193) (dec_true Shared03.fact189) (dec_false fact326) (dec_true fact327) (dec_false fact329) (dec_true Shared03.fact175) (dec_true fact331) (dec_false Shared03.fact181) (dec_false fact334) (dec_false Shared03.fact192) (dec_false Shared03.fact187) (dec_false Shared03.fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, Shared03.fact174, realises152⟩
-- 00000100001010101110000: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space)) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) := ⟨fact253, fact256, fact255, fact259, fact263, fact266, fact335, fact336, fact337, fact338, Shared01.fact142, fact280, fact282, fact339, fact340, fact342, Shared01.fact147, Shared01.fact146, Shared01.fact136, fact347, Shared01.fact143, fact276, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (480288 : Nat).testBit i.val) :=
  Core.mk_realises 480288 (dec_false fact253) (dec_false fact256) (dec_false fact255) (dec_false fact259) (dec_false fact263) (dec_true fact266) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true Shared01.fact142) (dec_false fact280) (dec_true fact282) (dec_false fact339) (dec_true fact340) (dec_false fact342) (dec_true Shared01.fact147) (dec_true Shared01.fact146) (dec_true Shared01.fact136) (dec_false fact347) (dec_false Shared01.fact143) (dec_false fact276) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (480288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, Shared01.fact145, realises154⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
