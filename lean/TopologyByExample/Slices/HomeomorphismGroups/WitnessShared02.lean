/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact2 : CompactSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact3 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact4 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact5 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact6 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact7 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact8 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact9 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
theorem fact10 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition12 : Nonempty Circle := by
  have h14 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h14
theorem fact13 : ¬(Subsingleton Circle) :=
  have _h15 : Nonempty Circle := condition12
  propLogic11 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact14 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic14 _ _ _ fact10 fact13 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition15 : Nonempty unitInterval := by
  have h19 : Nonempty unitInterval := inferInstance
  exact h19
theorem fact16 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h18 : Nonempty Circle := condition12
  have _h20 : Nonempty unitInterval := condition15
  propLogic32 _ _ _ fact14 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact17 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
theorem fact18 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact19 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact20 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic19 _ _ _ fact8 fact17 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
theorem fact22 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact23 : TopologicalSpace.SeparableSpace Circle :=
  propLogic15 _ _ _ fact22 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact24 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact18 fact23 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact25 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact26 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact27 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic16 _ _ _ fact24 fact26 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
theorem fact28 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact29 : T0Space Circle :=
  propLogic15 _ _ _ fact23 fact28 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact30 : T2Space unitInterval :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact31 : T1Space unitInterval :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact32 : T0Space unitInterval :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact33 : T0Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact29 fact32 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact34 : T2Space Circle :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact35 : T1Space Circle :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact36 : T1Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact35 fact31 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact37 : T2Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact34 fact30 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact39 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h53 : Nonempty Circle := condition12
  have _h54 : Nonempty unitInterval := condition15
  propLogic32 _ _ _ fact38 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact40 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact41 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact42 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact43 : Finite Bool :=
  have h60 : Finite Bool := inferInstance
  let : Finite Bool := h60
  (by
    let X := Bool
    let h_finite := h60
    exact (inferInstance))
theorem fact44 : CompactSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact45 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact46 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact48 : ¬(Subsingleton Bool) :=
  have h69 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h69
  (by
    let X := Bool
    let h_nontrivial := h69
    exact (not_subsingleton X))
theorem fact49 : ¬(PreconnectedSpace Bool) :=
  propLogic29 _ _ _ fact45 fact48 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact50 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact51 : TopologyByExample.CountableEndomorphisms Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Bool)))
theorem fact52 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Bool)))
theorem fact53 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact54 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact56 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic26 _ _ _ fact45 fact43 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact57 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic14 _ _ _ fact45 fact48 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact58 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact59 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact60 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact61 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact62 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic33 _ _ _ fact57 fact41 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact63 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact64 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact65 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact66 : T0Space Bool :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact67 : T1Space Bool :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact68 : T2Space Bool :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact69 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact70 : TotallyDisconnectedSpace Bool :=
  propLogic27 _ _ _ _ fact44 fact53 fact50 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact71 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact72 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact73 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact74 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact75 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact76 : CompactSpace Unit :=
  propLogic34 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact77 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact78 : Subsingleton Unit := inferInstance
theorem fact79 : DiscreteTopology Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact80 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact81 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact82 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact83 : Finite Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact84 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact85 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact86 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact87 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem fact88 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact89 : TopologyByExample.PunctiformSpace Unit :=
  propLogic35 _ _ _ fact75 fact72 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact90 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact91 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact92 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact93 : T0Space Unit :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact94 : T2Space Unit :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact95 : T1Space Unit :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact96 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact97 : TotallyDisconnectedSpace Unit :=
  propLogic26 _ _ _ fact76 fact89 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact98 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
theorem fact99 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact100 : ¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic36 _ _ fact99 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact101 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
theorem fact102 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact104 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact105 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact106 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact107 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact108 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact109 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact99 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact110 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic17 _ _ _ _ _ fact104 fact106 fact108 fact109 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact111 : ¬(Countable (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic36 _ _ fact110 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact112 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem fact113 : ¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic36 _ _ fact109 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact114 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogic9 _ _ _ fact112 fact111 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem fact115 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact116 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact115 fact115 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact117 : ¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
theorem fact118 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact119 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact118 fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact120 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact121 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact120 fact120 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact122 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact106 fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact123 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact105 fact105 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact124 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
theorem fact125 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact126 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic16 _ _ _ fact1 fact30 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact127 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact128 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact129 : ¬(DiscreteTopology unitInterval) :=
  propLogic11 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact130 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact131 : ¬(Subsingleton unitInterval) :=
  propLogic11 _ _ fact125 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact132 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic37 _ _ _ _ fact7 fact31 fact131 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact133 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact134 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact135 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic19 _ _ _ fact7 fact134 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact136 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact137 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic38 _ _ fact127 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact138 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic11 _ _ fact136 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact139 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic11 _ _ fact138 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
