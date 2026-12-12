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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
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
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact2 : CompactSpace (Circle × unitInterval) :=
  propLogic18 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact3 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact4 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact5 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact6 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact7 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact8 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic18 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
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
  propLogic18 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic26 _ _ _ fact8 fact17 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
theorem fact22 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact23 : TopologicalSpace.SeparableSpace Circle :=
  propLogic15 _ _ _ fact22 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact24 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact25 : T0Space Circle :=
  propLogic15 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact26 : T2Space unitInterval :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact27 : T1Space unitInterval :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact28 : T0Space unitInterval :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact29 : T0Space (Circle × unitInterval) :=
  propLogic18 _ _ _ fact25 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact30 : T2Space Circle :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact31 : T1Space Circle :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact32 : T1Space (Circle × unitInterval) :=
  propLogic18 _ _ _ fact31 fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact33 : T2Space (Circle × unitInterval) :=
  propLogic18 _ _ _ fact30 fact26 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact34 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h47 : Nonempty Circle := condition12
  have _h48 : Nonempty unitInterval := condition15
  propLogic32 _ _ _ fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact36 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact37 : ¬(Finite ℕ) :=
  have h53 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h53
  (by
    let X := ℕ
    let h_infinite := h53
    exact (Infinite.not_finite))
theorem fact38 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic20 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact39 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact40 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact41 : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact42 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact43 : ¬(Subsingleton ℕ) :=
  propLogic11 _ _ fact37 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact44 : ¬(PreconnectedSpace ℕ) :=
  propLogic20 _ _ _ fact36 fact43 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact45 : Countable ℕ :=
  have h66 : Countable ℕ := inferInstance
  let : Countable ℕ := h66
  (by
    let X := ℕ
    let h_countable := h66
    exact (inferInstance))
theorem fact46 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact47 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic20 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact48 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic11 _ _ fact47 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact49 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact50 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact51 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic14 _ _ _ fact36 fact43 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact52 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact53 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact54 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact55 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic11 _ _ fact38 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact56 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact57 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact58 : T0Space ℕ :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact59 : T2Space ℕ :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact60 : T1Space ℕ :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic27 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact62 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact63 : TotallySeparatedSpace ℕ :=
  propLogic12 _ _ _ fact62 fact58 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact64 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact65 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact66 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact67 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact68 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact69 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact70 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite :=
  propLogic18 _ _ _ fact68 fact69 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact72 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact73 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact74 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact75 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact76 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h115 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h114 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact74 fact75 h115
  exact h114
theorem fact77 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact68 fact69 fact76 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact78 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ _ _ fact78 fact67 fact77 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact80 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact81 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact82 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact83 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact84 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ _ fact83 fact76 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact85 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic9 _ _ _ fact81 fact77 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact86 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic11 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact87 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic33 _ _ _ _ fact73 fact83 fact86 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact88 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
theorem fact89 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact90 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ fact80 fact83 fact82 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact91 : T0Space TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact92 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact93 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ _ fact73 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact94 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic11 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact95 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact68 fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact96 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact89 fact89 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact97 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact74 fact74 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact98 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact78 fact78 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact99 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact91 fact91 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact100 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact83 fact83 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact101 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic19 _ _ fact69 fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact102 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact103 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic18 _ _ _ fact1 fact26 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact105 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact106 : ¬(DiscreteTopology unitInterval) :=
  propLogic11 _ _ fact104 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact108 : ¬(Subsingleton unitInterval) :=
  propLogic11 _ _ fact102 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact109 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic33 _ _ _ _ fact7 fact27 fact108 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact110 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact111 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact112 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic26 _ _ _ fact7 fact111 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact113 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact114 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic36 _ _ fact104 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact115 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic11 _ _ fact113 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact116 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic11 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
