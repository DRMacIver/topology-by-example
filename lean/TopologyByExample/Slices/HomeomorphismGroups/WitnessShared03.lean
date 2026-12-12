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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
theorem fact0 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact3 : T0Space Bool :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact4 : T0Space (ℕ → Bool) :=
  propLogic37 _ _ fact3 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact5 : ¬(Subsingleton Bool) :=
  have h11 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h11
  (by
    let X := Bool
    let h_nontrivial := h11
    exact (not_subsingleton X))
theorem fact6 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic38 _ _ fact5 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic39 _ _ _ _ fact0 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact8 : Finite Bool :=
  have h17 : Finite Bool := inferInstance
  let : Finite Bool := h17
  (by
    let X := Bool
    let h_finite := h17
    exact (inferInstance))
theorem fact9 : CompactSpace Bool :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact10 : CompactSpace (ℕ → Bool) :=
  propLogic37 _ _ fact9 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact11 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact12 : T2Space Bool :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact13 : T2Space (ℕ → Bool) :=
  propLogic37 _ _ fact12 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact14 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic18 _ _ _ fact10 fact13 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
theorem fact15 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact16 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact15 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact17 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact18 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact19 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact20 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact21 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact22 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic8 _ _ _ fact21 fact17 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem fact23 : ¬(Finite (ℕ → Bool)) :=
  propLogic11 _ _ fact17 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact24 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact25 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact26 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact27 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic14 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic21 _ _ fact27 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact29 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic37 _ _ fact11 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact30 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact31 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic37 _ _ fact30 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact32 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact33 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact34 : SecondCountableTopology (ℕ → Bool) :=
  propLogic37 _ _ fact33 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact35 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic40 _ _ _ _ _ fact31 fact16 fact34 fact6 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact36 : T1Space Bool :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact37 : T1Space (ℕ → Bool) :=
  propLogic37 _ _ fact36 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact38 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact39 : TotallyDisconnectedSpace Bool :=
  propLogic41 _ _ _ _ fact9 fact32 fact38 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact40 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic37 _ _ fact39 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact41 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact42 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact43 : ¬(PreconnectedSpace Bool) :=
  propLogic20 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact44 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact45 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact46 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact47 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact48 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact49 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic42 _ _ _ fact27 fact18 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact50 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact51 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact52 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact53 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact54 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact55 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact56 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact57 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact56 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact58 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic43 _ _ _ fact55 fact57 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact59 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact60 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact61 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact62 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact54 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact64 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact65 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact66 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic43 _ _ _ fact65 fact57 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact67 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact68 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact69 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact70 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact71 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact72 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact73 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact74 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact75 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact76 : CompactSpace Unit :=
  propLogic44 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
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
  propLogic45 _ _ _ fact75 fact72 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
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
  propLogic30 _ _ _ fact76 fact89 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared03
