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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.ConvexLocalArcs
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
theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact2 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact3 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact4 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact5 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact6 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact7 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact8 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact9 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic28 _ _ _ _ fact7 fact2 fact8 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition10 : Nonempty Circle := by
  have h9 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h9
theorem fact11 : ¬(Subsingleton Circle) :=
  have _h10 : Nonempty Circle := condition10
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact12 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic17 _ _ _ fact0 fact11 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact13 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact14 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact15 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact16 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact17 : TopologicalSpace.SeparableSpace Circle :=
  propLogic25 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact18 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact13 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact19 : T0Space Circle :=
  propLogic25 _ _ _ fact17 fact6 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact20 : T2Space Circle :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact21 : T1Space Circle :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact22 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact23 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic11 _ _ fact16 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact24 : ¬(TotallySeparatedSpace Circle) :=
  propLogic11 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact25 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact26 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact27 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact28 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact29 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact31 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact30 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact33 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact34 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact35 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact36 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact37 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact38 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact39 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact40 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact41 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact42 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact37 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact43 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact44 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact45 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact46 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact47 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact48 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact49 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact50 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact51 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact52 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic29 _ _ _ _ _ fact46 fact50 fact44 fact51 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact53 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact54 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact55 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h61 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h60 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact53 fact54 h61
  exact h60
theorem fact56 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact57 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
theorem fact58 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition59 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h67 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h67
theorem fact60 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h68 : Nonempty TopologyByExample.OpenRigidDendrite := condition59
  propLogic11 _ _ fact57 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic30 _ _ _ fact43 fact60 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact62 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact63 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact64 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic31 _ _ _ fact62 fact60 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact65 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact65 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact67 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact68 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact69 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic21 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact71 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact72 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact73 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact74 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact75 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact76 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition77 : Nonempty ℝ := by
  have h89 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h89
theorem fact78 : ¬(Subsingleton ℝ) :=
  have _h90 : Nonempty ℝ := condition77
  propLogic11 _ _ fact76 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact79 : ¬(Countable ℝ) :=
  propLogic6 _ _ _ fact71 fact78 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact80 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact81 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic8 _ _ _ fact80 fact79 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact82 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact83 : ¬(DiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact75 fact78 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact84 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact85 : ¬(Finite ℝ) :=
  propLogic11 _ _ fact72 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact87 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact88 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic17 _ _ _ fact67 fact78 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact89 : LocallyCompactSpace ℝ :=
  propLogic32 _ _ _ fact75 fact84 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact90 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact91 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact92 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact93 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact94 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact95 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact96 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic33 _ _ _ fact84 fact95 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact97 : T2Space ℝ :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact98 : T1Space ℝ :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact99 : T0Space ℝ :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact100 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic11 _ _ fact95 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact101 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact102 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact103 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact102 fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact105 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact106 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact105 fact105 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact107 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact108 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact107 fact107 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact109 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact110 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact109 fact109 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact111 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact112 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact113 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact112 fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact114 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact115 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact116 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact115 fact115 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact117 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ fact114 fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
