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
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact1 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact2 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact3 : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
theorem fact4 : CompactSpace Bool :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact5 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact8 : ¬(Subsingleton Bool) :=
  have h14 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h14
  (by
    let X := Bool
    let h_nontrivial := h14
    exact (not_subsingleton X))
theorem fact9 : ¬(PreconnectedSpace Bool) :=
  propLogic25 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact11 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact12 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact13 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic17 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact16 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact17 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact18 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact19 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact20 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic41 _ _ _ fact15 fact1 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact21 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact22 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact23 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact24 : T0Space Bool :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact25 : T2Space Bool :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact26 : T1Space Bool :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact27 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact28 : TotallyDisconnectedSpace Bool :=
  propLogic20 _ _ _ _ fact4 fact13 fact10 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact29 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact31 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact32 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact33 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact34 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact36 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact37 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact35 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact39 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact40 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact41 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact30 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact42 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact43 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact44 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact45 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact46 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact47 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact42 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact48 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact49 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact50 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact51 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact52 : CompactSpace Unit :=
  propLogic42 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact53 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact54 : Subsingleton Unit := inferInstance
theorem fact55 : DiscreteTopology Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact56 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact57 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact58 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact59 : Finite Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact60 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact61 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact62 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact63 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem fact64 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact65 : TopologyByExample.PunctiformSpace Unit :=
  propLogic43 _ _ _ fact51 fact48 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact66 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact67 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact68 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact69 : T0Space Unit :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact70 : T2Space Unit :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact71 : T1Space Unit :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact72 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact73 : TotallyDisconnectedSpace Unit :=
  propLogic29 _ _ _ fact52 fact65 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact74 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact75 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact77 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact78 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact79 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact80 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact81 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact82 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact78 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact83 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic44 _ _ _ _ _ fact77 fact81 fact75 fact82 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact84 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact85 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact86 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h128 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h127 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact84 fact85 h128
  exact h127
theorem fact87 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact88 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
theorem fact89 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition90 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h134 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h134
theorem fact91 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h135 : Nonempty TopologyByExample.OpenRigidDendrite := condition90
  propLogic11 _ _ fact88 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact92 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic23 _ _ _ fact74 fact91 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact93 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact94 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ _ fact93 fact91 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact96 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact97 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ fact96 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact98 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ fact89 fact89 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact99 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ fact84 fact84 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact100 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ fact94 fact94 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact101 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ fact81 fact81 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact102 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ fact80 fact80 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
