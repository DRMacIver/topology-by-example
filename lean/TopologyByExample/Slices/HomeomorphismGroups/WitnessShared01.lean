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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
  propLogic1 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact4 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact5 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact6 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact7 : T2Space Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact8 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic10 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact10 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact12 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact13 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact14 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact15 : ¬(Countable Circle) :=
  propLogic14 _ _ _ fact13 fact14 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact16 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact17 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic5 _ _ _ fact16 fact15 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Circle)))
theorem fact18 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact19 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact21 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic15 _ _ _ fact21 fact5 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (Circle)))
theorem fact23 : ¬(Subsingleton Circle) :=
  have _h29 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact24 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic7 _ _ _ fact0 fact23 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact25 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact26 : T1Space Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact27 : T0Space Circle :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic16 _ _ _ _ fact20 fact27 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Circle)))
theorem fact29 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact31 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
theorem fact32 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact33 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact34 : CompactSpace Unit :=
  propLogic17 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact35 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact36 : Subsingleton Unit := inferInstance
theorem fact37 : DiscreteTopology Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact38 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact39 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact40 : Finite Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact41 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact43 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact44 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
theorem fact45 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact46 : TopologyByExample.PunctiformSpace Unit :=
  propLogic18 _ _ _ fact33 fact29 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact47 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact48 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact49 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact50 : T0Space Unit :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact51 : T2Space Unit :=
  propLogic19 _ _ _ fact50 fact31 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Unit)))
theorem fact52 : T1Space Unit :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact53 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact54 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact55 : TotallyDisconnectedSpace Unit :=
  propLogic10 _ _ _ fact33 fact54 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact56 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact57 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact58 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
theorem fact60 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact61 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact62 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact64 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact65 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact67 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact68 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact70 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact71 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact70 fact70 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact72 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact73 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact74 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact73 fact73 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact75 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact76 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact77 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact76 fact76 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact78 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact79 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact80 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact79 fact79 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact81 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ fact78 fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
