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
public import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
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
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic3 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact4 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact5 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact6 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact7 : T2Space Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact8 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic16 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact10 : PreconnectedSpace Circle :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact12 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact13 : ¬(DiscreteTopology Circle) :=
  propLogic12 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact14 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact15 : ¬(Countable Circle) :=
  propLogic20 _ _ _ fact13 fact14 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic21 _ _ _ _ fact16 fact5 fact17 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact19 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic22 _ _ _ fact18 fact15 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact20 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact21 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty Circle := by
  have h25 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h25
theorem fact23 : ¬(Subsingleton Circle) :=
  have _h26 : Nonempty Circle := condition22
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact24 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic13 _ _ _ fact0 fact23 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact25 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact26 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact27 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact29 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact30 : TopologicalSpace.SeparableSpace Circle :=
  propLogic23 _ _ _ fact16 fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact31 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact6 fact30 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact32 : T0Space Circle :=
  propLogic23 _ _ _ fact30 fact14 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact33 : T1Space Circle :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact34 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact35 : ¬(TotallySeparatedSpace Circle) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic24 _ _ _ _ fact30 fact14 fact13 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (Circle)))
theorem fact37 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact38 : CompactSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact5 fact37 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact39 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact40 : PreconnectedSpace unitInterval :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact41 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact10 fact40 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition43 : Nonempty unitInterval := by
  have h57 : Nonempty unitInterval := inferInstance
  exact h57
theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h56 : Nonempty Circle := condition22
  have _h58 : Nonempty unitInterval := condition43
  propLogic25 _ _ _ fact24 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
theorem fact46 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact47 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact6 fact46 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic18 _ _ _ fact41 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
theorem fact49 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact50 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact51 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic16 _ _ _ fact31 fact50 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
theorem fact52 : T2Space unitInterval :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact53 : T1Space unitInterval :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact54 : T0Space unitInterval :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact55 : T0Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact32 fact54 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact56 : T1Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact33 fact53 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact57 : T2Space (Circle × unitInterval) :=
  propLogic16 _ _ _ fact7 fact52 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact58 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact59 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact60 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact61 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact62 : CompactSpace Unit :=
  propLogic26 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact63 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact64 : Subsingleton Unit := inferInstance
theorem fact65 : DiscreteTopology Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact66 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact67 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact68 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact69 : Finite Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact70 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact71 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact73 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
theorem fact74 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact75 : TopologyByExample.PunctiformSpace Unit :=
  propLogic27 _ _ _ fact61 fact58 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact76 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact77 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact78 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact79 : T0Space Unit :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact80 : T2Space Unit :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact81 : T1Space Unit :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact82 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact83 : TotallyDisconnectedSpace Unit :=
  propLogic14 _ _ _ fact62 fact75 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact84 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact85 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact86 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact87 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
theorem fact88 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact89 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact90 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic12 _ _ fact90 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact92 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact93 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact95 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact96 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
