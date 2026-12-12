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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic16 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact4 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact5 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact6 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7 : PreconnectedSpace Circle :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact8 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact9 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact10 : ¬(DiscreteTopology Circle) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact11 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact12 : ¬(Countable Circle) :=
  propLogic38 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact13 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact14 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic39 _ _ _ _ fact13 fact5 fact14 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact16 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic40 _ _ _ fact15 fact12 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact17 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact18 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition19 : Nonempty Circle := by
  have h21 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h21
theorem fact20 : ¬(Subsingleton Circle) :=
  have _h22 : Nonempty Circle := condition19
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic9 _ _ _ fact0 fact20 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact22 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact23 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact24 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact25 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact26 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact27 : TopologicalSpace.SeparableSpace Circle :=
  propLogic41 _ _ _ fact13 fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact28 : T0Space Circle :=
  propLogic41 _ _ _ fact27 fact11 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact29 : T2Space Circle :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact30 : T1Space Circle :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact31 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact32 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact34 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact35 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact36 : Finite Bool :=
  have h45 : Finite Bool := inferInstance
  let : Finite Bool := h45
  (by
    let X := Bool
    let h_finite := h45
    exact (inferInstance))
theorem fact37 : CompactSpace Bool :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact38 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact39 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact41 : ¬(Subsingleton Bool) :=
  have h54 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h54
  (by
    let X := Bool
    let h_nontrivial := h54
    exact (not_subsingleton X))
theorem fact42 : ¬(PreconnectedSpace Bool) :=
  propLogic16 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact43 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact44 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact45 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact46 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact48 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic9 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact49 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact50 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact51 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact52 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact53 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic42 _ _ _ fact48 fact34 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact54 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact55 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact56 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact57 : T0Space Bool :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact58 : T2Space Bool :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact59 : T1Space Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact60 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact61 : TotallyDisconnectedSpace Bool :=
  propLogic12 _ _ _ _ fact37 fact46 fact43 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact62 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact63 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact64 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact65 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact66 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact67 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact68 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic43 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact69 : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact70 : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem fact71 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact72 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact73 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact74 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact75 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact74 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact76 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic8 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact79 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic24 _ _ _ _ fact64 fact66 fact67 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact80 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact81 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic5 _ _ _ fact63 fact66 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact82 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact83 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact84 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact85 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
theorem fact86 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact87 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact88 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact89 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact91 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact92 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact93 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact94 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h140 : (DiscreteTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1
      let : DiscreteTopology TopologyByExample.ThreePointDiscrete := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder)
    have h139 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic0 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) fact88 h140
    exact h139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact95 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := by
  first
  | infer_instance
  |
    have h141 : (SecondCountableTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ThreePointDiscrete := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
    have h136 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic13 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact93 fact94 h141
    exact h136
theorem fact96 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact97 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact98 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact99 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact100 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact101 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact102 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact103 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic12 _ _ _ _ fact87 fact95 fact90 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact106 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ fact105 fact105 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact107 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact108 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ fact107 fact107 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact109 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact110 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact111 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ fact110 fact110 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact112 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact113 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact114 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ fact113 fact113 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact115 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ fact112 fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact116 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact117 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact116 fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact119 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact120 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact119 fact119 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact121 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact122 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact121 fact121 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact123 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact124 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact123 fact123 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact125 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact126 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact127 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact126 fact126 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact128 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact129 : T1Space TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact130 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact129 fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact131 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ fact128 fact128 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
